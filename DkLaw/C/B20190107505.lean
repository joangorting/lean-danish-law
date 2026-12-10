import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20230033929
import DkLaw.D.A20240100829
import DkLaw.D.A20240104529

namespace DkLaw.C.B20190107505
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 16, stk. 2", "A20140043329", "3", 0⟩, ⟨"§ 16, stk. 3", "A20140043329", "3", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20230033929", "7", 0⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := []
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

def extRefs_A20240100829_0 : List ExtParaRef := [⟨"§ 39, stk. 3", "A20240100829", "21", 0⟩, ⟨"§ 41, stk. 2", "A20240100829", "21", 0⟩]
def expectedExtFaults_A20240100829_0 : List ParaFault := []
theorem ext_verified_A20240100829_0 : checkExtParaRefsTo DkLaw.D.A20240100829.law extRefs_A20240100829_0 = expectedExtFaults_A20240100829_0 := by decide +kernel

def extRefs_A20240104529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240104529", "10", 0⟩, ⟨"§ 1, stk. 3", "A20240104529", "4", 0⟩, ⟨"§ 9, stk. 1", "A20240104529", "5", 0⟩, ⟨"§ 13, stk. 1", "A20240104529", "14", 2⟩, ⟨"§ 16, stk. 4", "A20240104529", "21", 7⟩, ⟨"§ 18, stk. 2", "A20240104529", "4", 0⟩, ⟨"§ 33, stk. 1", "A20240104529", "18 c", 1⟩, ⟨"§ 33, stk. 2", "A20240104529", "18 c", 4⟩, ⟨"§ 33, stk. 2", "A20240104529", "18 c", 5⟩, ⟨"§ 35", "A20240104529", "18 c", 1⟩, ⟨"§ 36", "A20240104529", "21", 8⟩, ⟨"§ 39, stk. 4", "A20240104529", "35", 0⟩, ⟨"§ 41, stk. 4", "A20240104529", "4", 0⟩, ⟨"Indledning (hjemmel)", "A20240104529", "12", 6⟩, ⟨"Indledning (hjemmel)", "A20240104529", "13", 3⟩, ⟨"Indledning (hjemmel)", "A20240104529", "19", 0⟩, ⟨"Indledning (hjemmel)", "A20240104529", "21", 5⟩]
def expectedExtFaults_A20240104529_0 : List ParaFault := []
theorem ext_verified_A20240104529_0 : checkExtParaRefsTo DkLaw.D.A20240104529.law extRefs_A20240104529_0 = expectedExtFaults_A20240104529_0 := by decide +kernel

end DkLaw.C.B20190107505
