import DkLaw.Basic
import DkLaw.D.A20260080829
import DkLaw.D.B20230117605

namespace DkLaw.C.B20180118305
open DkLaw

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260080829", "74 f", 1⟩, ⟨"§ 2, stk. 2", "A20260080829", "74 f", 1⟩, ⟨"§ 5, stk. 1", "A20260080829", "86", 0⟩, ⟨"§ 5, stk. 1", "A20260080829", "87", 0⟩, ⟨"§ 6, stk. 2", "A20260080829", "74 f", 2⟩, ⟨"§ 6, stk. 6", "A20260080829", "74 f", 3⟩, ⟨"§ 7, stk. 4", "A20260080829", "74 f", 2⟩, ⟨"§ 14, stk. 1", "A20260080829", "86", 0⟩, ⟨"§ 14, stk. 1", "A20260080829", "87", 0⟩, ⟨"§ 16, stk. 1", "A20260080829", "74 g", 0⟩, ⟨"§ 21, stk. 4", "A20260080829", "86", 1⟩, ⟨"§ 23, stk. 1", "A20260080829", "86", 0⟩, ⟨"§ 23, stk. 1", "A20260080829", "87", 0⟩, ⟨"§ 24, stk. 3", "A20260080829", "86", 0⟩, ⟨"§ 24, stk. 3", "A20260080829", "87", 0⟩, ⟨"§ 26, stk. 3", "A20260080829", "86", 1⟩, ⟨"§ 27, stk. 1", "A20260080829", "86", 0⟩, ⟨"§ 27, stk. 1", "A20260080829", "87", 0⟩, ⟨"Indledning (hjemmel)", "A20260080829", "74 f", 9⟩, ⟨"Indledning (hjemmel)", "A20260080829", "74 g", 6⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

def extRefs_B20230117605_0 : List ExtParaRef := [⟨"§ 18", "B20230117605", "5", 0⟩]
def expectedExtFaults_B20230117605_0 : List ParaFault := []
theorem ext_verified_B20230117605_0 : checkExtParaRefsTo DkLaw.D.B20230117605.law extRefs_B20230117605_0 = expectedExtFaults_B20230117605_0 := by decide +kernel

end DkLaw.C.B20180118305
