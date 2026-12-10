import DkLaw.Basic
import DkLaw.D.A20140095529
import DkLaw.D.B20190005805

namespace DkLaw.C.B20150082705
open DkLaw

def extRefs_A20140095529_0 : List ExtParaRef := [⟨"§ 2", "A20140095529", "4", 0⟩, ⟨"§ 2", "A20140095529", "5", 0⟩, ⟨"§ 3", "A20140095529", "5", 0⟩, ⟨"§ 3", "A20140095529", "12", 0⟩, ⟨"§ 4", "A20140095529", "4", 0⟩, ⟨"§ 4", "A20140095529", "5", 0⟩, ⟨"§ 6", "A20140095529", "4", 0⟩, ⟨"§ 6", "A20140095529", "5", 0⟩, ⟨"§ 8", "A20140095529", "4", 0⟩, ⟨"§ 8", "A20140095529", "5", 0⟩, ⟨"Indledning (hjemmel)", "A20140095529", "6", 0⟩, ⟨"Indledning (hjemmel)", "A20140095529", "14", 3⟩, ⟨"Indledning (hjemmel)", "A20140095529", "17", 2⟩, ⟨"Indledning (hjemmel)", "A20140095529", "18", 2⟩, ⟨"Indledning (hjemmel)", "A20140095529", "20", 1⟩, ⟨"Indledning (hjemmel)", "A20140095529", "21", 2⟩]
def expectedExtFaults_A20140095529_0 : List ParaFault := []
theorem ext_verified_A20140095529_0 : checkExtParaRefsTo DkLaw.D.A20140095529.law extRefs_A20140095529_0 = expectedExtFaults_A20140095529_0 := by decide +kernel

def extRefs_B20190005805_0 : List ExtParaRef := [⟨"§ 3", "B20190005805", "16", 0⟩]
def expectedExtFaults_B20190005805_0 : List ParaFault := []
theorem ext_verified_B20190005805_0 : checkExtParaRefsTo DkLaw.D.B20190005805.law extRefs_B20190005805_0 = expectedExtFaults_B20190005805_0 := by decide +kernel

end DkLaw.C.B20150082705
