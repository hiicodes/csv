# Load required packages
library(readxl)
library(writexl)
library(XML)

# -----------------------------------
# 1. Create Sample Data Frame
# -----------------------------------
data <- data.frame(
  ID = 1:3,
  Name = c("Arun", "Ballu", "Chirag"),
  Age = c(25, 30, 22)
)

# -----------------------------------
# 2. Write to sample.csv
# -----------------------------------
write.csv(data, "sample.csv", row.names = FALSE)
cat("Created sample.csv\n")

# -----------------------------------
# 3. Write to sample.xlsx
# -----------------------------------
write_xlsx(data, "sample.xlsx")
cat("Created sample.xlsx\n")

# -----------------------------------
# 4. Write to sample.xml
# -----------------------------------
xml_data <- newXMLNode("People")

for (i in 1:nrow(data)) {
  person <- newXMLNode("Person", parent = xml_data)
  newXMLNode("ID", data$ID[i], parent = person)
  newXMLNode("Name", data$Name[i], parent = person)
  newXMLNode("Age", data$Age[i], parent = person)
}

saveXML(xml_data, file = "sample.xml")
cat("Created sample.xml\n")

# -----------------------------------
# 5. Read sample.csv
# -----------------------------------
cat("\n--- CSV Data ---\n")
csv_data <- read.csv("sample.csv")
print(csv_data)

# -----------------------------------
# 6. Read sample.xlsx
# -----------------------------------
cat("\n--- Excel Data ---\n")
excel_data <- read_excel("sample.xlsx")
print(excel_data)

# -----------------------------------
# 7. Read sample.xml
# -----------------------------------
cat("\n--- XML Data ---\n")
xml_doc <- xmlParse("sample.xml")
xml_root <- xmlRoot(xml_doc)

# Extract and print each Person
for (person in xmlChildren(xml_root)) {
  id <- xmlValue(person[["ID"]])
  name <- xmlValue(person[["Name"]])
  age <- xmlValue(person[["Age"]])
  
  cat(sprintf("ID: %s, Name: %s, Age: %s\n", id, name, age))
}
