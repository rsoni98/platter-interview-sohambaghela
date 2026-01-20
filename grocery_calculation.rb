# { Item: [price, sale_price, sale_quantity] }
grocery = { milk: [3.97, 5.00, 2], bread: [2.17, 6.00, 3], banana: [0.99], apple: [0.89] }

puts "\n" + ["Item", "Unit Price", "Sale Price"].map { |h| h.ljust(12) }.join(" | ")
puts "-" * 50
grocery.each do |item, values|
  price = "$#{values[0]}"
  sale_price = values[1] && values[2] ? "#{values[2]} for $#{values[1]}" : " "
  puts [item.to_s.capitalize, price, sale_price].map { |v| v.to_s.ljust(12) }.join(" | ")
end

puts("Please enter all the items purchased separated by comma:")
cart = gets.chomp()
items = cart.split(',').map(&:strip)

item_with_quantity = items.tally

bill = {}
total_cost = 0.0
total_normal_cost = 0.0

item_with_quantity.each do |item, quantity|
  item_sym = item.to_sym

  if grocery.key?(item_sym)
    base_price, sale_price, sale_quantity = grocery[item_sym]
    cost_of_item = 0.0

    if sale_price && sale_quantity
      if quantity < sale_quantity
        cost_of_item = base_price * quantity
      else
        item_on_sale = quantity / sale_quantity
        normal_item = quantity % sale_quantity

        cost_of_item = (item_on_sale * sale_price) + (normal_item * base_price)
      end
    else
      cost_of_item = base_price * quantity
    end

    bill[item] = { quantity: quantity, cost: cost_of_item.round(2) }
    total_cost += cost_of_item
    total_normal_cost += base_price * quantity
  end
end

puts "\n" + ["Item", "Quantity", "Price"].map { |h| h.ljust(12) }.join(" | ")
puts "-" * 37

bill.each do |item, data|
  item_name = item.capitalize.ljust(12)
  quantity = data[:quantity].to_s.ljust(12)
  price = "$#{data[:cost]}".ljust(12)
  puts [item_name, quantity, price].join(" | ")
end
puts "Total price: $#{total_cost.round(2)}"
puts "You saved $#{(total_normal_cost.round - total_cost).round(2)} today."
puts "Thank you for shopping here, Visit again!"
