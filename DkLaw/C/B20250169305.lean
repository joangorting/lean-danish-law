import DkLaw.Basic
import DkLaw.D.A20260040229
import DkLaw.D.A20260064429
import DkLaw.D.A20260066729
import DkLaw.D.A20260066829

namespace DkLaw.C.B20250169305
open DkLaw

def extRefs_A20260040229_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20260040229", "83 a", 0⟩, ⟨"§ 3, stk. 2", "A20260040229", "86", 0⟩, ⟨"§ 3, stk. 2", "A20260040229", "96", 1⟩, ⟨"§ 3, stk. 2", "A20260040229", "99 a", 0⟩, ⟨"§ 3, stk. 2", "A20260040229", "99 b", 0⟩, ⟨"§ 3, stk. 2", "A20260040229", "101", 0⟩, ⟨"§ 3, stk. 3", "A20260040229", "49", 1⟩, ⟨"§ 3, stk. 3", "A20260040229", "83 b", 0⟩]
def expectedExtFaults_A20260040229_0 : List ParaFault := []
theorem ext_verified_A20260040229_0 : checkExtParaRefsTo DkLaw.D.A20260040229.law extRefs_A20260040229_0 = expectedExtFaults_A20260040229_0 := by decide +kernel

def extRefs_A20260064429_0 : List ExtParaRef := [⟨"§ 4", "A20260064429", "64", 0⟩, ⟨"§ 4", "A20260064429", "74", 0⟩]
def expectedExtFaults_A20260064429_0 : List ParaFault := []
theorem ext_verified_A20260064429_0 : checkExtParaRefsTo DkLaw.D.A20260064429.law extRefs_A20260064429_0 = expectedExtFaults_A20260064429_0 := by decide +kernel

def extRefs_A20260066729_0 : List ExtParaRef := [⟨"§ 3, stk. 3", "A20260066729", "59", 0⟩, ⟨"§ 3, stk. 3", "A20260066729", "81", 0⟩, ⟨"§ 3, stk. 3", "A20260066729", "4", 0⟩, ⟨"§ 4", "A20260066729", "59", 0⟩, ⟨"§ 4", "A20260066729", "81", 0⟩, ⟨"§ 14, stk. 5", "A20260066729", "59", 0⟩]
def expectedExtFaults_A20260066729_0 : List ParaFault := []
theorem ext_verified_A20260066729_0 : checkExtParaRefsTo DkLaw.D.A20260066729.law extRefs_A20260066729_0 = expectedExtFaults_A20260066729_0 := by decide +kernel

def extRefs_A20260066829_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260066829", "2", 0⟩, ⟨"Indledning (hjemmel)", "A20260066829", "14", 5⟩]
def expectedExtFaults_A20260066829_0 : List ParaFault := []
theorem ext_verified_A20260066829_0 : checkExtParaRefsTo DkLaw.D.A20260066829.law extRefs_A20260066829_0 = expectedExtFaults_A20260066829_0 := by decide +kernel

end DkLaw.C.B20250169305
