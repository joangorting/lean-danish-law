import DkLaw.Basic
import DkLaw.D.A20250069730
import DkLaw.D.A20250174129
import DkLaw.D.B20190153605

namespace DkLaw.C.B20250083405
open DkLaw

def extRefs_A20250069730_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20250069730", "10", 0⟩, ⟨"§ 8", "A20250069730", "9", 0⟩, ⟨"§ 12, stk. 1", "A20250069730", "13", 0⟩, ⟨"Indledning (hjemmel)", "A20250069730", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20250069730", "5", 4⟩, ⟨"Indledning (hjemmel)", "A20250069730", "8", 3⟩, ⟨"Indledning (hjemmel)", "A20250069730", "10", 2⟩, ⟨"Indledning (hjemmel)", "A20250069730", "12", 8⟩, ⟨"Indledning (hjemmel)", "A20250069730", "13", 5⟩]
def expectedExtFaults_A20250069730_0 : List ParaFault := []
theorem ext_verified_A20250069730_0 : checkExtParaRefsTo DkLaw.D.A20250069730.law extRefs_A20250069730_0 = expectedExtFaults_A20250069730_0 := by decide +kernel

def extRefs_A20250174129_0 : List ExtParaRef := [⟨"§ 3", "A20250174129", "34", 0⟩, ⟨"§ 3", "A20250174129", "37", 0⟩]
def expectedExtFaults_A20250174129_0 : List ParaFault := []
theorem ext_verified_A20250174129_0 : checkExtParaRefsTo DkLaw.D.A20250174129.law extRefs_A20250174129_0 = expectedExtFaults_A20250174129_0 := by decide +kernel

def extRefs_B20190153605_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "B20190153605", "1", 2⟩]
def expectedExtFaults_B20190153605_0 : List ParaFault := []
theorem ext_verified_B20190153605_0 : checkExtParaRefsTo DkLaw.D.B20190153605.law extRefs_B20190153605_0 = expectedExtFaults_B20190153605_0 := by decide +kernel

end DkLaw.C.B20250083405
