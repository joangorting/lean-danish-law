import DkLaw.Basic
import DkLaw.D.A20210128429
import DkLaw.D.A20210180729
import DkLaw.D.A20230001129
import DkLaw.D.A20240124329
import DkLaw.D.A20250150029

namespace DkLaw.C.B20050092805
open DkLaw

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20210128429", "20", 0⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20210180729_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20210180729", "2", 0⟩, ⟨"§ 5", "A20210180729", "34", 2⟩, ⟨"§ 5", "A20210180729", "25", 5⟩, ⟨"§ 5", "A20210180729", "35", 1⟩, ⟨"§ 5", "A20210180729", "35", 3⟩, ⟨"§ 5", "A20210180729", "33", 3⟩]
def expectedExtFaults_A20210180729_0 : List ParaFault := []
theorem ext_verified_A20210180729_0 : checkExtParaRefsTo DkLaw.D.A20210180729.law extRefs_A20210180729_0 = expectedExtFaults_A20210180729_0 := by decide +kernel

def extRefs_A20230001129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20230001129", "10", 1⟩, ⟨"§ 1, stk. 1", "A20230001129", "10", 2⟩, ⟨"§ 2, stk. 1", "A20230001129", "49", 0⟩, ⟨"§ 2, stk. 1", "A20230001129", "50", 0⟩, ⟨"§ 2, stk. 1", "A20230001129", "8", 3⟩, ⟨"§ 2, stk. 1", "A20230001129", "8", 4⟩, ⟨"§ 2, stk. 1", "A20230001129", "47", 0⟩, ⟨"§ 2, stk. 2", "A20230001129", "3", 0⟩, ⟨"§ 6, stk. 1", "A20230001129", "10", 3⟩, ⟨"§ 6, stk. 1", "A20230001129", "10", 4⟩, ⟨"§ 6, stk. 1", "A20230001129", "10", 5⟩, ⟨"§ 6, stk. 1", "A20230001129", "10", 6⟩, ⟨"§ 6, stk. 1", "A20230001129", "10", 7⟩, ⟨"§ 6, stk. 2", "A20230001129", "10", 6⟩, ⟨"§ 6, stk. 3", "A20230001129", "10", 7⟩, ⟨"§ 7, stk. 4", "A20230001129", "3", 1⟩, ⟨"§ 8", "A20230001129", "8", 3⟩, ⟨"§ 8", "A20230001129", "8", 4⟩, ⟨"§ 11, stk. 1", "A20230001129", "17", 3⟩, ⟨"§ 12, stk. 1", "A20230001129", "10", 3⟩, ⟨"§ 12, stk. 2", "A20230001129", "10", 3⟩, ⟨"§ 12, stk. 2", "A20230001129", "38", 0⟩, ⟨"§ 13", "A20230001129", "39", 1⟩, ⟨"§ 13", "A20230001129", "39", 2⟩, ⟨"§ 14, stk. 1", "A20230001129", "3", 2⟩, ⟨"§ 14, stk. 1", "A20230001129", "3", 1⟩, ⟨"§ 14, stk. 3", "A20230001129", "3", 2⟩, ⟨"§ 17, stk. 2", "A20230001129", "38", 0⟩, ⟨"§ 18, stk. 1", "A20230001129", "49", 0⟩, ⟨"§ 19, stk. 1", "A20230001129", "22", 0⟩, ⟨"§ 19, stk. 1", "A20230001129", "50", 0⟩, ⟨"§ 19, stk. 2", "A20230001129", "22", 1⟩, ⟨"§ 19, stk. 2", "A20230001129", "22", 2⟩, ⟨"§ 20, stk. 2", "A20230001129", "38", 0⟩]
def expectedExtFaults_A20230001129_0 : List ParaFault := []
theorem ext_verified_A20230001129_0 : checkExtParaRefsTo DkLaw.D.A20230001129.law extRefs_A20230001129_0 = expectedExtFaults_A20230001129_0 := by decide +kernel

def extRefs_A20240124329_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20240124329", "25", 1⟩, ⟨"§ 3, stk. 2", "A20240124329", "29", 1⟩, ⟨"§ 3, stk. 3", "A20240124329", "29", 1⟩, ⟨"§ 7, stk. 2", "A20240124329", "25", 1⟩, ⟨"§ 7, stk. 2", "A20240124329", "29", 1⟩, ⟨"§ 7, stk. 3", "A20240124329", "29", 1⟩, ⟨"§ 7, stk. 3", "A20240124329", "29", 2⟩, ⟨"§ 7, stk. 4", "A20240124329", "29", 2⟩]
def expectedExtFaults_A20240124329_0 : List ParaFault := []
theorem ext_verified_A20240124329_0 : checkExtParaRefsTo DkLaw.D.A20240124329.law extRefs_A20240124329_0 = expectedExtFaults_A20240124329_0 := by decide +kernel

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 14, stk. 3", "A20250150029", "8 a", 0⟩, ⟨"§ 14, stk. 3", "A20250150029", "12", 0⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

end DkLaw.C.B20050092805
