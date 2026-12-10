import DkLaw.Basic
import DkLaw.D.A20250108029
import DkLaw.D.A20260066729
import DkLaw.D.A20260079329

namespace DkLaw.C.B20190146505
open DkLaw

def extRefs_A20250108029_0 : List ExtParaRef := [⟨"§ 1", "A20250108029", "7", 0⟩]
def expectedExtFaults_A20250108029_0 : List ParaFault := []
theorem ext_verified_A20250108029_0 : checkExtParaRefsTo DkLaw.D.A20250108029.law extRefs_A20250108029_0 = expectedExtFaults_A20250108029_0 := by decide +kernel

def extRefs_A20260066729_0 : List ExtParaRef := [⟨"§ 1", "A20260066729", "24", 1⟩, ⟨"§ 1", "A20260066729", "24", 2⟩, ⟨"§ 1", "A20260066729", "24", 0⟩, ⟨"§ 2", "A20260066729", "24", 1⟩, ⟨"§ 2", "A20260066729", "24", 2⟩, ⟨"§ 3", "A20260066729", "25", 0⟩]
def expectedExtFaults_A20260066729_0 : List ParaFault := []
theorem ext_verified_A20260066729_0 : checkExtParaRefsTo DkLaw.D.A20260066729.law extRefs_A20260066729_0 = expectedExtFaults_A20260066729_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20260079329", "59", 0⟩, ⟨"§ 4, stk. 3", "A20260079329", "59", 0⟩, ⟨"Indledning (hjemmel)", "A20260079329", "73 g", 2⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := [⟨"§ 4, stk. 2", "A20260079329 § 59", "missing_para"⟩, ⟨"§ 4, stk. 3", "A20260079329 § 59", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20260079329 § 73 g", "missing_para"⟩]
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

end DkLaw.C.B20190146505
