module ResetSequenceHelper
  def reset_sequence(model_class)
    table_name = model_class.table_name
    max_id = model_class.maximum(:id) || 0
    ActiveRecord::Base.connection.execute("UPDATE sqlite_sequence SET seq = #{max_id} WHERE name = '#{table_name}'")
  end
end
