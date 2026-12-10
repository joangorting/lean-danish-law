import DkLaw.Basic
import DkLaw.D.A20210128429
import DkLaw.D.A20230118129
import DkLaw.D.A20240028029
import DkLaw.D.A20240124329
import DkLaw.D.A20240165130
import DkLaw.D.A20250105429
import DkLaw.D.A20260064229
import DkLaw.D.A20260080829
import DkLaw.D.B20250087605

namespace DkLaw.C.B20260003805
open DkLaw

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 10, stk. 4", "A20210128429", "5", 0⟩, ⟨"§ 10, stk. 4", "A20210128429", "10", 0⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20230118129_0 : List ExtParaRef := [⟨"§ 10, stk. 4", "A20230118129", "3", 0⟩]
def expectedExtFaults_A20230118129_0 : List ParaFault := []
theorem ext_verified_A20230118129_0 : checkExtParaRefsTo DkLaw.D.A20230118129.law extRefs_A20230118129_0 = expectedExtFaults_A20230118129_0 := by decide +kernel

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 16", "A20240028029", "97 a", 0⟩, ⟨"§ 16", "A20240028029", "96", 0⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := []
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20240124329_0 : List ExtParaRef := [⟨"§ 3, stk. 4", "A20240124329", "19", 0⟩, ⟨"§ 3, stk. 4", "A20240124329", "56", 3⟩, ⟨"§ 3, stk. 4", "A20240124329", "56", 5⟩]
def expectedExtFaults_A20240124329_0 : List ParaFault := []
theorem ext_verified_A20240124329_0 : checkExtParaRefsTo DkLaw.D.A20240124329.law extRefs_A20240124329_0 = expectedExtFaults_A20240124329_0 := by decide +kernel

def extRefs_A20240165130_0 : List ExtParaRef := [⟨"§ 3, stk. 7", "A20240165130", "24", 0⟩]
def expectedExtFaults_A20240165130_0 : List ParaFault := []
theorem ext_verified_A20240165130_0 : checkExtParaRefsTo DkLaw.D.A20240165130.law extRefs_A20240165130_0 = expectedExtFaults_A20240165130_0 := by decide +kernel

def extRefs_A20250105429_0 : List ExtParaRef := [⟨"§ 1, stk. 6", "A20250105429", "4", 0⟩, ⟨"§ 3, stk. 1", "A20250105429", "3", 0⟩]
def expectedExtFaults_A20250105429_0 : List ParaFault := []
theorem ext_verified_A20250105429_0 : checkExtParaRefsTo DkLaw.D.A20250105429.law extRefs_A20250105429_0 = expectedExtFaults_A20250105429_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 3, stk. 7", "A20260064229", "87", 0⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260080829", "90 b", 0⟩, ⟨"§ 1, stk. 10", "A20260080829", "46", 1⟩, ⟨"§ 3, stk. 8", "A20260080829", "47", 0⟩, ⟨"§ 5, stk. 2", "A20260080829", "54", 0⟩, ⟨"§ 9, stk. 1", "A20260080829", "47", 0⟩, ⟨"§ 9, stk. 1", "A20260080829", "70", 0⟩, ⟨"§ 10, stk. 5", "A20260080829", "47", 1⟩, ⟨"§ 11, stk. 1", "A20260080829", "54", 0⟩, ⟨"§ 11, stk. 1", "A20260080829", "47", 0⟩, ⟨"§ 11, stk. 1", "A20260080829", "70", 0⟩, ⟨"§ 11, stk. 2", "A20260080829", "54", 0⟩, ⟨"§ 11, stk. 2", "A20260080829", "47", 0⟩, ⟨"§ 11, stk. 2", "A20260080829", "70", 0⟩, ⟨"§ 12, stk. 1", "A20260080829", "53", 14⟩, ⟨"§ 12, stk. 1", "A20260080829", "47", 0⟩, ⟨"§ 12, stk. 1", "A20260080829", "70", 0⟩, ⟨"§ 12, stk. 1", "A20260080829", "48", 0⟩, ⟨"§ 13, stk. 1", "A20260080829", "48", 0⟩, ⟨"§ 13, stk. 1", "A20260080829", "47", 0⟩, ⟨"§ 13, stk. 1", "A20260080829", "70", 0⟩, ⟨"§ 13, stk. 2", "A20260080829", "54", 0⟩, ⟨"§ 13, stk. 2", "A20260080829", "47", 0⟩, ⟨"§ 13, stk. 2", "A20260080829", "70", 0⟩, ⟨"§ 13, stk. 2", "A20260080829", "55", 1⟩, ⟨"§ 13, stk. 2", "A20260080829", "53", 12⟩, ⟨"§ 13, stk. 2", "A20260080829", "57 a", 0⟩, ⟨"§ 13, stk. 3", "A20260080829", "47", 0⟩, ⟨"§ 13, stk. 3", "A20260080829", "70", 0⟩, ⟨"§ 13, stk. 3", "A20260080829", "54", 0⟩, ⟨"§ 13, stk. 4", "A20260080829", "54", 0⟩, ⟨"§ 13, stk. 4", "A20260080829", "47", 0⟩, ⟨"§ 13, stk. 4", "A20260080829", "70", 0⟩, ⟨"§ 13, stk. 5", "A20260080829", "47", 0⟩, ⟨"§ 13, stk. 5", "A20260080829", "70", 0⟩, ⟨"§ 13, stk. 5", "A20260080829", "55", 4⟩, ⟨"§ 13, stk. 8", "A20260080829", "48", 0⟩, ⟨"§ 13, stk. 8", "A20260080829", "47", 0⟩, ⟨"§ 13, stk. 8", "A20260080829", "70", 0⟩, ⟨"§ 15", "A20260080829", "52 e", 0⟩, ⟨"§ 15", "A20260080829", "55", 1⟩, ⟨"§ 15", "A20260080829", "48", 0⟩, ⟨"§ 15", "A20260080829", "47", 0⟩, ⟨"§ 15", "A20260080829", "70", 0⟩, ⟨"§ 16", "A20260080829", "48 a", 0⟩, ⟨"§ 17, stk. 1", "A20260080829", "47", 0⟩, ⟨"§ 17, stk. 1", "A20260080829", "70", 0⟩, ⟨"§ 17, stk. 2", "A20260080829", "53", 2⟩, ⟨"§ 17, stk. 2", "A20260080829", "53", 8⟩, ⟨"§ 17, stk. 2", "A20260080829", "47", 0⟩, ⟨"§ 17, stk. 2", "A20260080829", "70", 0⟩, ⟨"§ 17, stk. 3", "A20260080829", "62", 3⟩, ⟨"§ 17, stk. 4", "A20260080829", "54", 0⟩, ⟨"§ 17, stk. 4", "A20260080829", "53", 3⟩, ⟨"§ 17, stk. 4", "A20260080829", "53", 9⟩, ⟨"§ 17, stk. 6", "A20260080829", "75 h", 0⟩, ⟨"§ 18", "A20260080829", "47", 0⟩, ⟨"§ 18", "A20260080829", "70", 0⟩, ⟨"§ 19", "A20260080829", "47", 0⟩, ⟨"§ 19", "A20260080829", "70", 0⟩, ⟨"§ 20, stk. 2", "A20260080829", "53", 2⟩, ⟨"§ 20, stk. 2", "A20260080829", "53", 5⟩, ⟨"§ 20, stk. 2", "A20260080829", "49", 5⟩, ⟨"§ 20, stk. 2", "A20260080829", "49", 6⟩, ⟨"Indledning (hjemmel)", "A20260080829", "51 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260080829", "52 f", 0⟩, ⟨"Indledning (hjemmel)", "A20260080829", "95", 0⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

def extRefs_B20250087605_0 : List ExtParaRef := [⟨"§ 7, stk. 3", "B20250087605", "22", 0⟩, ⟨"§ 7, stk. 4", "B20250087605", "22 a", 0⟩]
def expectedExtFaults_B20250087605_0 : List ParaFault := [⟨"§ 7, stk. 4", "B20250087605 § 22 a", "missing_para"⟩]
theorem ext_verified_B20250087605_0 : checkExtParaRefsTo DkLaw.D.B20250087605.law extRefs_B20250087605_0 = expectedExtFaults_B20250087605_0 := by decide +kernel

end DkLaw.C.B20260003805
