import DkLaw.Basic
import DkLaw.D.A20250099529
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829
import DkLaw.D.A20260079329
import DkLaw.D.A20260097029
import DkLaw.D.A20260098229

namespace DkLaw.C.B20250169105
open DkLaw

def extRefs_A20250099529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250099529", "5", 1⟩, ⟨"§ 1, stk. 1", "A20250099529", "7", 1⟩, ⟨"§ 1, stk. 2", "A20250099529", "5", 1⟩, ⟨"§ 1, stk. 2", "A20250099529", "7", 1⟩, ⟨"§ 2, stk. 1", "A20250099529", "5", 1⟩, ⟨"§ 2, stk. 1", "A20250099529", "7", 1⟩, ⟨"§ 2, stk. 2", "A20250099529", "5", 1⟩, ⟨"§ 2, stk. 2", "A20250099529", "7", 1⟩, ⟨"§ 3, stk. 1", "A20250099529", "5", 1⟩, ⟨"§ 3, stk. 2", "A20250099529", "52", 2⟩, ⟨"§ 3, stk. 2", "A20250099529", "5", 1⟩, ⟨"§ 4", "A20250099529", "5", 1⟩, ⟨"§ 4", "A20250099529", "7", 1⟩, ⟨"Indledning (hjemmel)", "A20250099529", "5", 2⟩]
def expectedExtFaults_A20250099529_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20250099529 § 5, stk. 2", "stk_out_of_range"⟩]
theorem ext_verified_A20250099529_0 : checkExtParaRefsTo DkLaw.D.A20250099529.law extRefs_A20250099529_0 = expectedExtFaults_A20250099529_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250129429", "16", 1⟩, ⟨"§ 1, stk. 1", "A20250129429", "69", 0⟩, ⟨"§ 1, stk. 1", "A20250129429", "68", 0⟩, ⟨"§ 2, stk. 1", "A20250129429", "70", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250129829", "765", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260079329", "29", 0⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := []
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260097029", "45", 0⟩, ⟨"§ 3, stk. 1", "A20260097029", "46", 0⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260098229", "78", 0⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

end DkLaw.C.B20250169105
