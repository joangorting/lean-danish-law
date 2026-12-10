import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20260064129
import DkLaw.D.A20260098229

namespace DkLaw.C.B20060064205
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 2", "A20250129429", "68", 0⟩, ⟨"§ 2", "A20250129429", "69", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 1", "A20260064129", "140", 1⟩, ⟨"§ 1", "A20260064129", "140", 3⟩, ⟨"§ 1", "A20260064129", "141", 0⟩, ⟨"§ 2", "A20260064129", "141", 0⟩, ⟨"§ 2", "A20260064129", "140", 3⟩, ⟨"§ 2", "A20260064129", "52", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := [⟨"§ 1", "A20260064129 § 140", "repealed_para"⟩, ⟨"§ 1", "A20260064129 § 140", "repealed_para"⟩, ⟨"§ 2", "A20260064129 § 140", "repealed_para"⟩, ⟨"§ 2", "A20260064129 § 52", "missing_para"⟩]
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 2", "A20260098229", "31", 2⟩, ⟨"§ 2", "A20260098229", "95", 2⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

end DkLaw.C.B20060064205
