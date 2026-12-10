import DkLaw.Basic
import DkLaw.D.A20170041030
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829
import DkLaw.D.A20260098229

namespace DkLaw.C.B20170113405
open DkLaw

def extRefs_A20170041030_0 : List ExtParaRef := [⟨"§ 4", "A20170041030", "14", 2⟩, ⟨"Indledning (hjemmel)", "A20170041030", "14", 2⟩]
def expectedExtFaults_A20170041030_0 : List ParaFault := []
theorem ext_verified_A20170041030_0 : checkExtParaRefsTo DkLaw.D.A20170041030.law extRefs_A20170041030_0 = expectedExtFaults_A20170041030_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20250129429", "68", 0⟩, ⟨"§ 1, stk. 2", "A20250129429", "69", 0⟩, ⟨"§ 1, stk. 2", "A20250129429", "73", 0⟩, ⟨"§ 1, stk. 2", "A20250129429", "74 a", 0⟩, ⟨"§ 1, stk. 2", "A20250129429", "70", 0⟩, ⟨"§ 5, stk. 3", "A20250129429", "68", 0⟩, ⟨"§ 5, stk. 3", "A20250129429", "69", 0⟩, ⟨"§ 5, stk. 3", "A20250129429", "73", 0⟩, ⟨"§ 5, stk. 4", "A20250129429", "74 a", 0⟩, ⟨"§ 8, stk. 2", "A20250129429", "68", 0⟩, ⟨"§ 8, stk. 2", "A20250129429", "69", 0⟩, ⟨"§ 8, stk. 2", "A20250129429", "73", 0⟩, ⟨"§ 8, stk. 2", "A20250129429", "72", 1⟩, ⟨"§ 8, stk. 3", "A20250129429", "74 a", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 4", "A20250129829", "13", 2⟩, ⟨"Indledning (hjemmel)", "A20250129829", "741 g", 3⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 5, stk. 2", "A20260098229", "78", 0⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

end DkLaw.C.B20170113405
