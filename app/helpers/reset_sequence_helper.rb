module ResetSequenceHelper
  def reset_sequence(table_name)
    ActiveRecord::Base.connection.execute("UPDATE sqlite_sequence SET seq = (SELECT MAX(id) FROM #{table_name}) WHERE name = '#{table_name}'")
  end
end
