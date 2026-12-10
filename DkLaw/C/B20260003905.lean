import DkLaw.Basic
import DkLaw.D.A20170100229
import DkLaw.D.A20240028029
import DkLaw.D.A20250105429
import DkLaw.D.A20260080829
import DkLaw.D.B20230117605
import DkLaw.D.B20250083705
import DkLaw.D.B20250087605

namespace DkLaw.C.B20260003905
open DkLaw

def extRefs_A20170100229_0 : List ExtParaRef := [⟨"§ 25", "A20170100229", "8", 0⟩, ⟨"§ 25", "A20170100229", "2 b", 0⟩, ⟨"§ 25", "A20170100229", "2 a", 0⟩]
def expectedExtFaults_A20170100229_0 : List ParaFault := []
theorem ext_verified_A20170100229_0 : checkExtParaRefsTo DkLaw.D.A20170100229.law extRefs_A20170100229_0 = expectedExtFaults_A20170100229_0 := by decide +kernel

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 36, stk. 5", "A20240028029", "96", 0⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := []
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20250105429_0 : List ExtParaRef := [⟨"§ 47, stk. 2", "A20250105429", "3", 0⟩]
def expectedExtFaults_A20250105429_0 : List ParaFault := []
theorem ext_verified_A20250105429_0 : checkExtParaRefsTo DkLaw.D.A20250105429.law extRefs_A20250105429_0 = expectedExtFaults_A20250105429_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260080829", "55", 1⟩, ⟨"§ 1, stk. 1", "A20260080829", "55", 2⟩, ⟨"§ 1, stk. 2", "A20260080829", "46", 0⟩, ⟨"§ 1, stk. 2", "A20260080829", "49", 5⟩, ⟨"§ 1, stk. 2", "A20260080829", "58", 0⟩, ⟨"§ 1, stk. 2", "A20260080829", "56 a", 0⟩, ⟨"§ 1, stk. 2", "A20260080829", "59", 0⟩, ⟨"§ 1, stk. 2", "A20260080829", "60", 0⟩, ⟨"§ 1, stk. 2", "A20260080829", "73", 0⟩, ⟨"§ 6", "A20260080829", "62", 3⟩, ⟨"§ 8, stk. 1", "A20260080829", "49", 5⟩, ⟨"§ 8, stk. 3", "A20260080829", "49", 5⟩, ⟨"§ 8, stk. 4", "A20260080829", "49", 5⟩, ⟨"§ 10, stk. 1", "A20260080829", "85 e", 0⟩, ⟨"§ 10, stk. 1", "A20260080829", "86", 0⟩, ⟨"§ 28, stk. 2", "A20260080829", "52", 0⟩, ⟨"§ 33, stk. 1", "A20260080829", "53", 1⟩, ⟨"§ 33, stk. 1", "A20260080829", "53", 2⟩, ⟨"§ 33, stk. 1", "A20260080829", "53", 8⟩, ⟨"§ 33, stk. 1", "A20260080829", "54", 0⟩, ⟨"§ 33, stk. 1", "A20260080829", "63", 2⟩, ⟨"§ 33, stk. 1", "A20260080829", "55", 4⟩, ⟨"§ 36, stk. 2", "A20260080829", "55", 1⟩, ⟨"§ 36, stk. 4", "A20260080829", "62", 3⟩, ⟨"§ 36, stk. 7", "A20260080829", "55", 1⟩, ⟨"§ 39, stk. 1", "A20260080829", "48", 0⟩, ⟨"§ 39, stk. 1", "A20260080829", "47", 0⟩, ⟨"§ 39, stk. 1", "A20260080829", "70", 0⟩, ⟨"§ 39, stk. 5", "A20260080829", "55", 1⟩, ⟨"§ 47, stk. 2", "A20260080829", "53", 12⟩, ⟨"Indledning (hjemmel)", "A20260080829", "46", 7⟩, ⟨"Indledning (hjemmel)", "A20260080829", "51 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260080829", "56 a", 7⟩, ⟨"Indledning (hjemmel)", "A20260080829", "57 a", 8⟩, ⟨"Indledning (hjemmel)", "A20260080829", "58", 1⟩, ⟨"Indledning (hjemmel)", "A20260080829", "59", 4⟩, ⟨"Indledning (hjemmel)", "A20260080829", "60", 8⟩, ⟨"Indledning (hjemmel)", "A20260080829", "62", 10⟩, ⟨"Indledning (hjemmel)", "A20260080829", "63", 5⟩, ⟨"Indledning (hjemmel)", "A20260080829", "73", 9⟩, ⟨"Indledning (hjemmel)", "A20260080829", "84", 10⟩, ⟨"Indledning (hjemmel)", "A20260080829", "85 e", 5⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

def extRefs_B20230117605_0 : List ExtParaRef := [⟨"§ 16, stk. 1", "B20230117605", "20", 0⟩, ⟨"§ 31, stk. 1", "B20230117605", "20", 0⟩]
def expectedExtFaults_B20230117605_0 : List ParaFault := []
theorem ext_verified_B20230117605_0 : checkExtParaRefsTo DkLaw.D.B20230117605.law extRefs_B20230117605_0 = expectedExtFaults_B20230117605_0 := by decide +kernel

def extRefs_B20250083705_0 : List ExtParaRef := [⟨"§ 8, stk. 2", "B20250083705", "8", 1⟩]
def expectedExtFaults_B20250083705_0 : List ParaFault := []
theorem ext_verified_B20250083705_0 : checkExtParaRefsTo DkLaw.D.B20250083705.law extRefs_B20250083705_0 = expectedExtFaults_B20250083705_0 := by decide +kernel

def extRefs_B20250087605_0 : List ExtParaRef := [⟨"§ 37, stk. 2", "B20250087605", "23", 1⟩, ⟨"§ 37, stk. 2", "B20250087605", "23", 2⟩]
def expectedExtFaults_B20250087605_0 : List ParaFault := []
theorem ext_verified_B20250087605_0 : checkExtParaRefsTo DkLaw.D.B20250087605.law extRefs_B20250087605_0 = expectedExtFaults_B20250087605_0 := by decide +kernel

end DkLaw.C.B20260003905
