import DkLaw.Basic
import DkLaw.D.A20170027530
import DkLaw.D.A20260094029

namespace DkLaw.C.B20250113305
open DkLaw

def extRefs_A20170027530_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20170027530", "2", 1⟩, ⟨"Indledning (hjemmel)", "A20170027530", "2", 4⟩, ⟨"Indledning (hjemmel)", "A20170027530", "4", 0⟩]
def expectedExtFaults_A20170027530_0 : List ParaFault := []
theorem ext_verified_A20170027530_0 : checkExtParaRefsTo DkLaw.D.A20170027530.law extRefs_A20170027530_0 = expectedExtFaults_A20170027530_0 := by decide +kernel

def extRefs_A20260094029_0 : List ExtParaRef := [⟨"§ 3, stk. 4", "A20260094029", "17", 0⟩, ⟨"§ 3, stk. 4", "A20260094029", "18", 0⟩]
def expectedExtFaults_A20260094029_0 : List ParaFault := []
theorem ext_verified_A20260094029_0 : checkExtParaRefsTo DkLaw.D.A20260094029.law extRefs_A20260094029_0 = expectedExtFaults_A20260094029_0 := by decide +kernel

end DkLaw.C.B20250113305
