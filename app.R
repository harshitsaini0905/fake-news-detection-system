library(shiny)
library(readr)
library(dplyr)
library(tm)
library(keras)

news_data <- read_csv("sample_news.csv", show_col_types = FALSE)
news_data <- news_data %>% mutate(label_num = ifelse(label == "fake", 1, 0))

clean_text <- function(text_vector) {
  corpus <- VCorpus(VectorSource(text_vector))
  corpus <- tm_map(corpus, content_transformer(tolower))
  corpus <- tm_map(corpus, removePunctuation)
  corpus <- tm_map(corpus, removeNumbers)
  corpus <- tm_map(corpus, removeWords, stopwords("en"))
  corpus <- tm_map(corpus, stripWhitespace)
  sapply(corpus, as.character)
}

cleaned_text <- clean_text(news_data$text)
max_words <- 1000
max_len <- 100

tokenizer <- text_tokenizer(num_words = max_words)
fit_text_tokenizer(tokenizer, cleaned_text)
sequences <- texts_to_sequences(tokenizer, cleaned_text)
x_data <- pad_sequences(sequences, maxlen = max_len)
y_data <- news_data$label_num

model <- keras_model_sequential() %>%
  layer_embedding(input_dim = max_words, output_dim = 32, input_length = max_len) %>%
  layer_flatten() %>%
  layer_dense(units = 64, activation = "relu") %>%
  layer_dropout(rate = 0.3) %>%
  layer_dense(units = 1, activation = "sigmoid")

model %>% compile(
  optimizer = "adam",
  loss = "binary_crossentropy",
  metrics = c("accuracy")
)

model %>% fit(x_data, y_data, epochs = 10, batch_size = 2, verbose = 0)

predict_news <- function(news_text) {
  new_seq <- texts_to_sequences(tokenizer, clean_text(news_text))
  new_pad <- pad_sequences(new_seq, maxlen = max_len)
  pred <- model %>% predict(new_pad)
  if (pred > 0.5) {
    return("Fake News Detected")
  } else {
    return("Real News Detected")
  }
}

ui <- fluidPage(
  titlePanel("Fake News Detection System"),
  sidebarLayout(
    sidebarPanel(
      textAreaInput("news", "Enter News Text:", rows = 8, placeholder = "Paste or type a news article here..."),
      actionButton("check", "Detect")
    ),
    mainPanel(
      h3("Prediction Result"),
      textOutput("result")
    )
  )
)

server <- function(input, output) {
  observeEvent(input$check, {
    req(input$news)
    output$result <- renderText({
      predict_news(input$news)
    })
  })
}

shinyApp(ui = ui, server = server)
