import DkLaw.Basic
import DkLaw.D.A20230001229
import DkLaw.D.A20250001729

namespace DkLaw.C.B20190124505
open DkLaw

def extRefs_A20230001229_0 : List ExtParaRef := [⟨"§ 69", "A20230001229", "7", 0⟩, ⟨"§ 69", "A20230001229", "15", 0⟩, ⟨"§ 69", "A20230001229", "16", 0⟩]
def expectedExtFaults_A20230001229_0 : List ParaFault := []
theorem ext_verified_A20230001229_0 : checkExtParaRefsTo DkLaw.D.A20230001229.law extRefs_A20230001229_0 = expectedExtFaults_A20230001229_0 := by decide +kernel

def extRefs_A20250001729_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20250001729", "8", 0⟩, ⟨"§ 50, stk. 2", "A20250001729", "8 j", 0⟩, ⟨"§ 53", "A20250001729", "8 e", 3⟩, ⟨"§ 70, stk. 2", "A20250001729", "5 b", 5⟩, ⟨"§ 78, stk. 4", "A20250001729", "8 g", 0⟩, ⟨"§ 81, stk. 5", "A20250001729", "8 b", 0⟩, ⟨"Indledning (hjemmel)", "A20250001729", "8 l", 0⟩, ⟨"Indledning (hjemmel)", "A20250001729", "14 a", 2⟩]
def expectedExtFaults_A20250001729_0 : List ParaFault := []
theorem ext_verified_A20250001729_0 : checkExtParaRefsTo DkLaw.D.A20250001729.law extRefs_A20250001729_0 = expectedExtFaults_A20250001729_0 := by decide +kernel

end DkLaw.C.B20190124505
