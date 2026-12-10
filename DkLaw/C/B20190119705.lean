import DkLaw.Basic
import DkLaw.D.A20240001229
import DkLaw.D.A20240046029
import DkLaw.D.A20250117629
import DkLaw.D.A20250122829
import DkLaw.D.A20260002429
import DkLaw.D.A20260098429

namespace DkLaw.C.B20190119705
open DkLaw

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240001229", "11", 0⟩, ⟨"§ 2", "A20240001229", "6", 2⟩, ⟨"§ 4", "A20240001229", "71", 0⟩, ⟨"§ 4", "A20240001229", "1", 0⟩, ⟨"§ 4", "A20240001229", "3", 0⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := []
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 2", "A20240046029", "1", 0⟩, ⟨"§ 6, stk. 2", "A20240046029", "55", 0⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20250117629_0 : List ExtParaRef := [⟨"§ 2", "A20250117629", "32", 3⟩]
def expectedExtFaults_A20250117629_0 : List ParaFault := []
theorem ext_verified_A20250117629_0 : checkExtParaRefsTo DkLaw.D.A20250117629.law extRefs_A20250117629_0 = expectedExtFaults_A20250117629_0 := by decide +kernel

def extRefs_A20250122829_0 : List ExtParaRef := [⟨"§ 3", "A20250122829", "26", 2⟩, ⟨"§ 3", "A20250122829", "27", 1⟩, ⟨"Indledning (hjemmel)", "A20250122829", "35", 1⟩, ⟨"Indledning (hjemmel)", "A20250122829", "35", 2⟩, ⟨"Indledning (hjemmel)", "A20250122829", "35", 3⟩, ⟨"Indledning (hjemmel)", "A20250122829", "35", 4⟩]
def expectedExtFaults_A20250122829_0 : List ParaFault := []
theorem ext_verified_A20250122829_0 : checkExtParaRefsTo DkLaw.D.A20250122829.law extRefs_A20250122829_0 = expectedExtFaults_A20250122829_0 := by decide +kernel

def extRefs_A20260002429_0 : List ExtParaRef := [⟨"§ 2", "A20260002429", "2", 1⟩]
def expectedExtFaults_A20260002429_0 : List ParaFault := []
theorem ext_verified_A20260002429_0 : checkExtParaRefsTo DkLaw.D.A20260002429.law extRefs_A20260002429_0 = expectedExtFaults_A20260002429_0 := by decide +kernel

def extRefs_A20260098429_0 : List ExtParaRef := [⟨"§ 6, stk. 2", "A20260098429", "29 d", 0⟩]
def expectedExtFaults_A20260098429_0 : List ParaFault := []
theorem ext_verified_A20260098429_0 : checkExtParaRefsTo DkLaw.D.A20260098429.law extRefs_A20260098429_0 = expectedExtFaults_A20260098429_0 := by decide +kernel

end DkLaw.C.B20190119705
