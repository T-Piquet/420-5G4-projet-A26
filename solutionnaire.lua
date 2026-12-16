bricks = {} -- Doit être défini à l'extérieur du load pour pouvoir initialiser ses fonctions


function love.load()

ball = {} -- Initialisaer la balle
ball.position_x = 300
ball.position_y = 400
ball.speed_x = 300
ball.speed_y = 300
ball.radius = 10

platform = {} -- Initiialiser la platforme
platform.position_x = 350
platform.position_y = 500
platform.speed_x = 300
platform.width = 70
platform.height = 20

bricks.rows = 7 -- Initialiser le tableau de briques
bricks.columns = 11
bricks.top_left_position_x = 70
bricks.top_left_position_y = 50
bricks.brick_width = 50
bricks.brick_height = 30
bricks.horizontal_distance = 10
bricks.vertical_distance = 15
bricks.current_level_bricks = {}

for row = 1, bricks.rows do -- Loader le niveau (briques)
    for col = 1, bricks.columns do
        local new_brick_position_x = bricks.top_left_position_x +   
        ( col - 1 ) *
        ( bricks.brick_width + bricks.horizontal_distance )
        local new_brick_position_y = bricks.top_left_position_y +   
        ( row - 1 ) *
        ( bricks.brick_height + bricks.vertical_distance )     
        local new_brick = {
            position_x = new_brick_position_x,
            position_y = new_brick_position_y,
            width = bricks.brick_width,
            height = bricks.brick_height
        }
        table.insert(bricks.current_level_bricks, new_brick)             
    end      
end   

local wall_thickness = 5 -- Initialiser les murs

left_wall = {}
left_wall.position_x = 0
left_wall.position_y = 0
left_wall.width = wall_thickness
left_wall.height = love.graphics.getHeight()

right_wall = {}
right_wall.position_x = love.graphics.getWidth() - wall_thickness
right_wall.position_y = 0
right_wall.width = wall_thickness
right_wall.height = love.graphics.getHeight()

top_wall = {}
top_wall.position_x = 0
top_wall.position_y = 0
top_wall.width = love.graphics.getWidth()
top_wall.height = wall_thickness

bottom_wall = {}
bottom_wall.position_x = 0
bottom_wall.position_y = love.graphics.getHeight() - wall_thickness
bottom_wall.width = love.graphics.getWidth()
bottom_wall.height = wall_thickness

end

function ball_rectangle_collision(ball, rectangle) -- Collisions générales
    local ball_rect = {
        x = ball.position_x - ball.radius,
        y = ball.position_y - ball.radius,
        width = ball.radius * 2,
        height = ball.radius * 2
    }

    local rect = {
        x = rectangle.position_x,
        y = rectangle.position_y,
        width = rectangle.width,
        height = rectangle.height
    }

    local overlap, shift_x, shift_y =
        check_rectangles_overlap(rect, ball_rect)

    if overlap then
        rebound({x = shift_x, y = shift_y})
    end
end

function check_rectangles_overlap( a, b ) -- Vérifie si deux rectangles sont en contact
   local overlap = false
   local shift_b_x, shift_b_y = 0, 0
   if not( a.x + a.width < b.x  or b.x + b.width < a.x  or
           a.y + a.height < b.y or b.y + b.height < a.y ) then
      overlap = true
      if ( a.x + a.width / 2 ) < ( b.x + b.width / 2 ) then
         shift_b_x = ( a.x + a.width ) - b.x                    
      else 
         shift_b_x = a.x - ( b.x + b.width )                    
      end
      if ( a.y + a.height / 2 ) < ( b.y + b.height / 2 ) then
         shift_b_y = ( a.y + a.height ) - b.y                   
      else
         shift_b_y = a.y - ( b.y + b.height )                   
      end      
   end
   return overlap, shift_b_x, shift_b_y                         
end

function ball_bricks_collision( ball, bricks ) -- Collisions spéicifiques aux briques (tableau d'objets)
   local overlap, shift_ball_x, shift_ball_y

   local ball_rect = {
        x = ball.position_x - ball.radius,
        y = ball.position_y - ball.radius,
        width = ball.radius * 2,
        height = ball.radius * 2
    }

   for i, brick in pairs( bricks.current_level_bricks ) do   

    local rect = {
        x = brick.position_x,
        y = brick.position_y,
        width = brick.width,
        height = brick.height
    }

      overlap, shift_ball_x, shift_ball_y =
         check_rectangles_overlap( rect, ball_rect )
      if overlap then    
         rebound( {x = shift_ball_x, y = shift_ball_y} )
         table.remove( bricks.current_level_bricks, i )
      end
   end
end


function rebound(shift_ball) -- Fait rebondir la balle

    local min_shift = math.min(
        math.abs(shift_ball.x),
        math.abs(shift_ball.y)
    )

    if math.abs(shift_ball.x) == min_shift then
        shift_ball.y = 0
    else
        shift_ball.x = 0
    end

    ball.position_x = ball.position_x + shift_ball.x
    ball.position_y = ball.position_y + shift_ball.y

    if shift_ball.x ~= 0 then
        ball.speed_x = -ball.speed_x
    end

    if shift_ball.y ~= 0 then
        ball.speed_y = -ball.speed_y
    end
end
 
function love.update( dt )
    -- Fait bouger la balle
   ball.position_x = ball.position_x + ball.speed_x * dt
   ball.position_y = ball.position_y + ball.speed_y * dt
   
   -- Fait bouger la platforme
   if love.keyboard.isDown("right") and platform.position_x + platform.width < 780 then
      platform.position_x = platform.position_x + (platform.speed_x * dt)
   end
   if love.keyboard.isDown("left") and platform.position_x > 0 then
      platform.position_x = platform.position_x - (platform.speed_x * dt)
   end

   -- Vérifie toutes les collisions possibles
    ball_rectangle_collision(ball, left_wall)
    ball_rectangle_collision(ball, right_wall)
    ball_rectangle_collision(ball, top_wall)
    ball_rectangle_collision(ball, bottom_wall)
    ball_bricks_collision(ball, bricks)
    ball_rectangle_collision(ball, platform)

    -- Vérifie si la partie est terminée
    check_partie_termine(ball.position_y)

end

function check_partie_termine(y) -- Vérifie si la partie est ganger ou perdue, puis lance le quit event
    if y > 500 or #bricks.current_level_bricks == 0 then
        love.event.quit()
    end
end
 
function love.draw()

    -- Dessine la balle
   local segments_in_circle = 16
   love.graphics.circle( 'line',
			 ball.position_x,
			 ball.position_y,
			 ball.radius,
			 segments_in_circle )
   love.graphics.rectangle( 'line',
			    platform.position_x,
			    platform.position_y,
			    platform.width,
			    platform.height )

    -- Dessine les briques
   for _, brick in pairs(bricks.current_level_bricks) do
    love.graphics.rectangle(
        "line",
        brick.position_x,
        brick.position_y,
        brick.width,
        brick.height
    )
end

    -- Dessine les murs

    love.graphics.rectangle( 'line',
			    left_wall.position_x,
			    left_wall.position_y,
			    left_wall.width,
			    left_wall.height )

    love.graphics.rectangle( 'line',
			    right_wall.position_x,
			    right_wall.position_y,
			    right_wall.width,
			    right_wall.height )
    love.graphics.rectangle( 'line',
			    top_wall.position_x,
			    top_wall.position_y,
			    top_wall.width,
			    top_wall.height )
    love.graphics.rectangle( 'line',
			    bottom_wall.position_x,
			    bottom_wall.position_y,
			    bottom_wall.width,
			    bottom_wall.height )
end

-- Quitter proprement

function love.quit()
  print("Thanks for playing! Come back soon!")
end