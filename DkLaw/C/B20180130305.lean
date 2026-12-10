import DkLaw.Basic
import DkLaw.D.A20240001229
import DkLaw.D.A20250047729
import DkLaw.D.A20250122829
import DkLaw.D.A20260098429

namespace DkLaw.C.B20180130305
open DkLaw

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20240001229", "4", 1⟩, ⟨"§ 5", "A20240001229", "14", 1⟩, ⟨"§ 8", "A20240001229", "29", 4⟩, ⟨"§ 8", "A20240001229", "30", 1⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := []
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

def extRefs_A20250047729_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20250047729", "1", 0⟩]
def expectedExtFaults_A20250047729_0 : List ParaFault := []
theorem ext_verified_A20250047729_0 : checkExtParaRefsTo DkLaw.D.A20250047729.law extRefs_A20250047729_0 = expectedExtFaults_A20250047729_0 := by decide +kernel

def extRefs_A20250122829_0 : List ExtParaRef := [⟨"§ 6", "A20250122829", "26", 0⟩, ⟨"§ 6", "A20250122829", "27", 0⟩, ⟨"Indledning (hjemmel)", "A20250122829", "35", 1⟩, ⟨"Indledning (hjemmel)", "A20250122829", "35", 4⟩]
def expectedExtFaults_A20250122829_0 : List ParaFault := []
theorem ext_verified_A20250122829_0 : checkExtParaRefsTo DkLaw.D.A20250122829.law extRefs_A20250122829_0 = expectedExtFaults_A20250122829_0 := by decide +kernel

def extRefs_A20260098429_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20260098429", "23", 0⟩, ⟨"§ 2, stk. 1", "A20260098429", "29 a", 0⟩, ⟨"§ 2, stk. 3", "A20260098429", "29 a", 4⟩, ⟨"§ 2, stk. 3", "A20260098429", "30 a", 8⟩, ⟨"§ 2, stk. 4", "A20260098429", "30 a", 7⟩, ⟨"§ 3, stk. 2", "A20260098429", "29 a", 6⟩, ⟨"§ 3, stk. 3", "A20260098429", "29 c", 0⟩, ⟨"§ 7", "A20260098429", "10", 2⟩, ⟨"§ 9, stk. 2", "A20260098429", "30 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260098429", "25", 0⟩, ⟨"Indledning (hjemmel)", "A20260098429", "29 c", 0⟩, ⟨"Indledning (hjemmel)", "A20260098429", "30", 7⟩, ⟨"Indledning (hjemmel)", "A20260098429", "40", 0⟩]
def expectedExtFaults_A20260098429_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20260098429 § 30, stk. 7", "stk_out_of_range"⟩]
theorem ext_verified_A20260098429_0 : checkExtParaRefsTo DkLaw.D.A20260098429.law extRefs_A20260098429_0 = expectedExtFaults_A20260098429_0 := by decide +kernel

end DkLaw.C.B20180130305
