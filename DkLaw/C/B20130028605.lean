import DkLaw.Basic
import DkLaw.D.A19680022530
import DkLaw.D.A20240033529

namespace DkLaw.C.B20130028605
open DkLaw

def extRefs_A19680022530_0 : List ExtParaRef := [⟨"§ 6", "A19680022530", "2", 4⟩]
def expectedExtFaults_A19680022530_0 : List ParaFault := []
theorem ext_verified_A19680022530_0 : checkExtParaRefsTo DkLaw.D.A19680022530.law extRefs_A19680022530_0 = expectedExtFaults_A19680022530_0 := by decide +kernel

def extRefs_A20240033529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240033529", "1", 1⟩, ⟨"§ 1, stk. 1", "A20240033529", "49", 0⟩, ⟨"§ 3", "A20240033529", "27", 0⟩, ⟨"§ 3", "A20240033529", "30", 0⟩, ⟨"§ 3", "A20240033529", "49", 0⟩, ⟨"§ 7, stk. 3", "A20240033529", "32", 0⟩, ⟨"§ 17, stk. 1", "A20240033529", "65", 1⟩, ⟨"§ 17, stk. 1", "A20240033529", "65", 2⟩, ⟨"§ 17, stk. 1", "A20240033529", "66", 0⟩, ⟨"Indledning (hjemmel)", "A20240033529", "70", 1⟩, ⟨"Indledning (hjemmel)", "A20240033529", "73", 0⟩]
def expectedExtFaults_A20240033529_0 : List ParaFault := []
theorem ext_verified_A20240033529_0 : checkExtParaRefsTo DkLaw.D.A20240033529.law extRefs_A20240033529_0 = expectedExtFaults_A20240033529_0 := by decide +kernel

end DkLaw.C.B20130028605
