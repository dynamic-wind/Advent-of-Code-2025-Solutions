local ffi = require("ffi");
local scip = ffi.load("scip");

ffi.cdef[[
/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */
/*                                                                           */
/*                  This file is part of the program and library             */
/*         SCIP --- Solving Constraint Integer Programs                      */
/*                                                                           */
/*  Copyright (c) 2002-2026 Zuse Institute Berlin (ZIB)                      */
/*                                                                           */
/*  Licensed under the Apache License, Version 2.0 (the "License");          */
/*  you may not use this file except in compliance with the License.         */
/*  You may obtain a copy of the License at                                  */
/*                                                                           */
/*      http://www.apache.org/licenses/LICENSE-2.0                           */
/*                                                                           */
/*  Unless required by applicable law or agreed to in writing, software      */
/*  distributed under the License is distributed on an "AS IS" BASIS,        */
/*  WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied. */
/*  See the License for the specific language governing permissions and      */
/*  limitations under the License.                                           */
/*                                                                           */
/*  You should have received a copy of the Apache-2.0 license                */
/*  along with SCIP; see the file LICENSE. If not visit scipopt.org.         */
/*                                                                           */
/* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * */

enum SCIP_Retcode
{
   SCIP_OKAY               =  +1,       /**< normal termination */
   SCIP_ERROR              =   0,       /**< unspecified error */
   SCIP_NOMEMORY           =  -1,       /**< insufficient memory error */
   SCIP_READERROR          =  -2,       /**< read error */
   SCIP_WRITEERROR         =  -3,       /**< write error */
   SCIP_NOFILE             =  -4,       /**< file not found error */
   SCIP_FILECREATEERROR    =  -5,       /**< cannot create file */
   SCIP_LPERROR            =  -6,       /**< error in LP solver */
   SCIP_NOPROBLEM          =  -7,       /**< no problem exists */
   SCIP_INVALIDCALL        =  -8,       /**< method cannot be called at this time in solution process */
   SCIP_INVALIDDATA        =  -9,       /**< error in input data */
   SCIP_INVALIDRESULT      = -10,       /**< method returned an invalid result code */
   SCIP_PLUGINNOTFOUND     = -11,       /**< a required plugin was not found */
   SCIP_PARAMETERUNKNOWN   = -12,       /**< the parameter with the given name was not found */
   SCIP_PARAMETERWRONGTYPE = -13,       /**< the parameter is not of the expected type */
   SCIP_PARAMETERWRONGVAL  = -14,       /**< the value is invalid for the given parameter */
   SCIP_KEYALREADYEXISTING = -15,       /**< the given key is already existing in table */
   SCIP_MAXDEPTHLEVEL      = -16,       /**< maximal branching depth level exceeded */
   SCIP_BRANCHERROR        = -17,       /**< no branching could be created */
   SCIP_NOTIMPLEMENTED     = -18        /**< function not implemented */
};
typedef enum SCIP_Retcode SCIP_RETCODE;           /**< return code for SCIP method */

typedef struct Scip SCIP;               /**< SCIP main data structure */

SCIP_RETCODE SCIPcreate(
   SCIP**                scip                /**< pointer to SCIP data structure */
   );
SCIP_RETCODE SCIPincludeDefaultPlugins(
   SCIP*                 scip                /**< SCIP data structure */
   );
typedef struct SCIP_Messagehdlr SCIP_MESSAGEHDLR;           /**< message handler */
SCIP_MESSAGEHDLR* SCIPgetMessagehdlr(
   SCIP*                 scip                /**< SCIP data structure */
   );
typedef unsigned int SCIP_Bool;              /**< type used for Boolean values */
void SCIPmessagehdlrSetQuiet(
   SCIP_MESSAGEHDLR*     messagehdlr,        /**< message handler */
   SCIP_Bool             quiet               /**< should screen messages be suppressed? */
   );
SCIP_RETCODE SCIPcreateProbBasic(
   SCIP*                 scip,               /**< SCIP data structure */
   const char*           name                /**< problem name */
   );
typedef struct SCIP_Var SCIP_VAR;                 /**< variable of the problem */
typedef double SCIP_Real;                         /**< type used for floating point values */
enum SCIP_Vartype
{
   SCIP_VARTYPE_BINARY     = 0,              /**< binary variable: \f$ x \in \{0,1\} \f$ */
   SCIP_VARTYPE_INTEGER    = 1,              /**< integer variable: \f$ x \in \{lb, \dots, ub\} \f$ */
   SCIP_VARTYPE_IMPLINT    = 2,              /**< @deprecated use `SCIPcreateVarImpl()` or `SCIPvarChgImplType()` to control implied integrality */
   SCIP_VARTYPE_CONTINUOUS = 3               /**< continuous variable: \f$ lb \leq x \leq ub \f$ */
};
typedef enum SCIP_Vartype SCIP_VARTYPE;
SCIP_RETCODE SCIPcreateVarBasic(
   SCIP*                 scip,               /**< SCIP data structure */
   SCIP_VAR**            var,                /**< pointer to variable object */
   const char*           name,               /**< name of variable, or NULL for automatic name creation */
   SCIP_Real             lb,                 /**< lower bound of variable */
   SCIP_Real             ub,                 /**< upper bound of variable */
   SCIP_Real             obj,                /**< objective function value */
   SCIP_VARTYPE          vartype             /**< type of variable */
   );
SCIP_RETCODE SCIPaddVar(
   SCIP*                 scip,               /**< SCIP data structure */
   SCIP_VAR*             var                 /**< variable to add */
   );
typedef struct SCIP_Cons SCIP_CONS;               /**< constraint data structure */
SCIP_RETCODE SCIPcreateConsBasicLinear(
   SCIP*                 scip,               /**< SCIP data structure */
   SCIP_CONS**           cons,               /**< pointer to hold the created constraint */
   const char*           name,               /**< name of constraint */
   int                   nvars,              /**< number of nonzeros in the constraint */
   SCIP_VAR**            vars,               /**< array with variables of constraint entries */
   SCIP_Real*            vals,               /**< array with coefficients of constraint entries */
   SCIP_Real             lhs,                /**< left hand side of constraint */
   SCIP_Real             rhs                 /**< right hand side of constraint */
   );
SCIP_RETCODE SCIPaddCoefLinear(
   SCIP*                 scip,               /**< SCIP data structure */
   SCIP_CONS*            cons,               /**< constraint data */
   SCIP_VAR*             var,                /**< variable of constraint entry */
   SCIP_Real             val                 /**< coefficient of constraint entry */
   );
SCIP_RETCODE SCIPaddCons(
   SCIP*                 scip,               /**< SCIP data structure */
   SCIP_CONS*            cons                /**< constraint to add */
   );
SCIP_RETCODE SCIPsolve(
   SCIP*                 scip                /**< SCIP data structure */
   );
typedef struct SCIP_Sol SCIP_SOL;                 /**< primal CIP solution */
SCIP_SOL* SCIPgetBestSol(
   SCIP*                 scip                /**< SCIP data structure */
   );
SCIP_Real SCIPgetSolOrigObj(
   SCIP*                 scip,               /**< SCIP data structure */
   SCIP_SOL*             sol                 /**< primal solution, or NULL for current LP/pseudo objective value */
   );
SCIP_RETCODE SCIPreleaseVar(
   SCIP*                 scip,               /**< SCIP data structure */
   SCIP_VAR**            var                 /**< pointer to variable */
   );
SCIP_RETCODE SCIPreleaseCons(
   SCIP*                 scip,               /**< SCIP data structure */
   SCIP_CONS**           cons                /**< pointer to constraint */
   );
SCIP_RETCODE SCIPfree(
   SCIP**                scip                /**< pointer to SCIP data structure */
   );
]]

local function parse_line(line)
    local tokens = {};
    for token in string.gmatch(line, "%S+") do
        tokens[#tokens+1] = token
    end

    local result = {};

    local indicator_lights = 0;
    for i = 2, #tokens[1]-1 do
        if string.sub(tokens[1], i, i) == "#" then
            indicator_lights = bit.bor(indicator_lights, bit.lshift(1, (i-2)));
        end
    end
    result.indicator_lights = indicator_lights;

    local buttons = {};
    for i = 2, #tokens-1 do
        local mask = 0;
        for light in string.gmatch(tokens[i], "%d+") do
            mask = bit.bor(mask, bit.lshift(1, tonumber(light)));
        end
        buttons[#buttons+1] = mask;
    end
    result.buttons = buttons;

    local joltage_requirements = {};
    for joltage in string.gmatch(tokens[#tokens], "%d+") do
        joltage_requirements[#joltage_requirements+1] = tonumber(joltage);
    end
    result.joltage_requirements = joltage_requirements;

    return result;
end

local answer = 0;

while true do
    local line = io.read();
    if line == nil then break; end
    local machine = parse_line(line);

    local m = #machine.joltage_requirements;
    local n = #machine.buttons;

    local a = {};
    for i = 1, m do
        for j = 1, n do
            if bit.band(machine.buttons[j], bit.lshift(1, i-1)) ~= 0 then
                a[(i-1)*n + j] = true;
            else
                a[(i-1)*n + j] = false;
            end
        end
    end

    local b = machine.joltage_requirements;

    local scip_world_ptr = ffi.new("SCIP*[1]", nil);
    assert(scip.SCIPcreate(scip_world_ptr) == scip.SCIP_OKAY);
    local scip_world = scip_world_ptr[0];

    assert(scip.SCIPincludeDefaultPlugins(scip_world) == scip.SCIP_OKAY);
    scip.SCIPmessagehdlrSetQuiet(scip.SCIPgetMessagehdlr(scip_world), 1);

    assert(scip.SCIPcreateProbBasic(scip_world, "uwu") == scip.SCIP_OKAY);

    local variables = {};
    for j = 1, n do
        local var_ptr = ffi.new("SCIP_VAR*[1]", nil);
        local name = "V-" .. tostring(j);

        assert(scip.SCIPcreateVarBasic(
            scip_world, var_ptr, name, 0.0, 1000.0,
            1.0, scip.SCIP_VARTYPE_INTEGER
        ) == scip.SCIP_OKAY);
        local var = var_ptr[0];

        assert(scip.SCIPaddVar(scip_world, var) == scip.SCIP_OKAY);
        variables[#variables+1] = var;
    end

    local constraints = {};
    for i = 1, m do
        local cons_ptr = ffi.new("SCIP_CONS*[1]", nil);
        local name = "C-" .. tostring(i);
        local target = b[i];

        assert(scip.SCIPcreateConsBasicLinear(
            scip_world, cons_ptr, name, 0, nil, nil, target, target
        ) == scip.SCIP_OKAY);
        local cons = cons_ptr[0];

        for j = 1, n do
            if a[(i-1)*n + j] then
                assert(scip.SCIPaddCoefLinear(
                    scip_world, cons, variables[j], 1.0
                ) == scip.SCIP_OKAY);
            end
        end

        assert(scip.SCIPaddCons(scip_world, cons) == scip.SCIP_OKAY);
        constraints[#constraints+1] = cons;
    end

    assert(scip.SCIPsolve(scip_world) == scip.SCIP_OKAY);
    local sol = scip.SCIPgetBestSol(scip_world);
    answer = answer + scip.SCIPgetSolOrigObj(scip_world, sol);

    for j = 1, n do
        local var_ptr = ffi.new("SCIP_VAR*[1]", variables[j]);
        assert(scip.SCIPreleaseVar(scip_world, var_ptr) == scip.SCIP_OKAY);
    end

    for i = 1, m do
        local cons_ptr = ffi.new("SCIP_CONS*[1]", constraints[i]);
        assert(scip.SCIPreleaseCons(scip_world, cons_ptr) == scip.SCIP_OKAY);
    end

    assert(scip.SCIPfree(scip_world_ptr) == scip.SCIP_OKAY);
end

print(answer);
