import DkLaw.Basic
import DkLaw.D.A20190079129
import DkLaw.D.A20250053729
import DkLaw.D.A20260037929

namespace DkLaw.C.B20180094405
open DkLaw

def extRefs_A20190079129_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20190079129", "1", 0⟩, ⟨"§ 3", "A20190079129", "3", 1⟩, ⟨"§ 3", "A20190079129", "3", 2⟩, ⟨"§ 3", "A20190079129", "3", 3⟩, ⟨"§ 4, stk. 1", "A20190079129", "3", 0⟩]
def expectedExtFaults_A20190079129_0 : List ParaFault := []
theorem ext_verified_A20190079129_0 : checkExtParaRefsTo DkLaw.D.A20190079129.law extRefs_A20190079129_0 = expectedExtFaults_A20190079129_0 := by decide +kernel

def extRefs_A20250053729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250053729", "6 c", 0⟩]
def expectedExtFaults_A20250053729_0 : List ParaFault := []
theorem ext_verified_A20250053729_0 : checkExtParaRefsTo DkLaw.D.A20250053729.law extRefs_A20250053729_0 = expectedExtFaults_A20250053729_0 := by decide +kernel

def extRefs_A20260037929_0 : List ExtParaRef := [⟨"§ 3", "A20260037929", "6", 0⟩, ⟨"§ 3", "A20260037929", "8", 0⟩]
def expectedExtFaults_A20260037929_0 : List ParaFault := []
theorem ext_verified_A20260037929_0 : checkExtParaRefsTo DkLaw.D.A20260037929.law extRefs_A20260037929_0 = expectedExtFaults_A20260037929_0 := by decide +kernel

end DkLaw.C.B20180094405
