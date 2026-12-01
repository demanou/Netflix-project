from awsglue.context import GlueContext
from pyspark.context import SparkContext

sc = SparkContext()
glueContext = GlueContext(sc)

print("Hello World Glue Job Started")
print("Glue Job Completed Successfully")