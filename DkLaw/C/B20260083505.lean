import DkLaw.Basic
import DkLaw.D.A20240092729
import DkLaw.D.A20240103129
import DkLaw.D.B20250048705

namespace DkLaw.C.B20260083505
open DkLaw

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20240092729", "3", 0⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

def extRefs_A20240103129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240103129", "3", 4⟩, ⟨"Indledning (hjemmel)", "A20240103129", "3", 5⟩, ⟨"Indledning (hjemmel)", "A20240103129", "3", 7⟩]
def expectedExtFaults_A20240103129_0 : List ParaFault := []
theorem ext_verified_A20240103129_0 : checkExtParaRefsTo DkLaw.D.A20240103129.law extRefs_A20240103129_0 = expectedExtFaults_A20240103129_0 := by decide +kernel

def extRefs_B20250048705_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "B20250048705", "22", 2⟩, ⟨"§ 3, stk. 3", "B20250048705", "22", 8⟩, ⟨"§ 6", "B20250048705", "4", 0⟩, ⟨"§ 6", "B20250048705", "5", 0⟩, ⟨"§ 6", "B20250048705", "28", 5⟩, ⟨"§ 7", "B20250048705", "28", 0⟩, ⟨"§ 8", "B20250048705", "27", 1⟩, ⟨"§ 8", "B20250048705", "27", 2⟩, ⟨"§ 9", "B20250048705", "27", 3⟩]
def expectedExtFaults_B20250048705_0 : List ParaFault := []
theorem ext_verified_B20250048705_0 : checkExtParaRefsTo DkLaw.D.B20250048705.law extRefs_B20250048705_0 = expectedExtFaults_B20250048705_0 := by decide +kernel

end DkLaw.C.B20260083505
