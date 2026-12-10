import DkLaw.Basic
import DkLaw.D.A20220022129
import DkLaw.D.A20230034629

namespace DkLaw.C.B20150169705
open DkLaw

def extRefs_A20220022129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20220022129", "1", 3⟩, ⟨"Indledning (hjemmel)", "A20220022129", "3", 0⟩, ⟨"Indledning (hjemmel)", "A20220022129", "6", 0⟩, ⟨"Indledning (hjemmel)", "A20220022129", "32", 0⟩]
def expectedExtFaults_A20220022129_0 : List ParaFault := []
theorem ext_verified_A20220022129_0 : checkExtParaRefsTo DkLaw.D.A20220022129.law extRefs_A20220022129_0 = expectedExtFaults_A20220022129_0 := by decide +kernel

def extRefs_A20230034629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230034629", "12", 2⟩, ⟨"Indledning (hjemmel)", "A20230034629", "12", 3⟩, ⟨"Indledning (hjemmel)", "A20230034629", "24", 7⟩, ⟨"Indledning (hjemmel)", "A20230034629", "34", 4⟩]
def expectedExtFaults_A20230034629_0 : List ParaFault := []
theorem ext_verified_A20230034629_0 : checkExtParaRefsTo DkLaw.D.A20230034629.law extRefs_A20230034629_0 = expectedExtFaults_A20230034629_0 := by decide +kernel

end DkLaw.C.B20150169705
