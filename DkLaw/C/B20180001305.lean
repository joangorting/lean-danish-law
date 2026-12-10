import DkLaw.Basic
import DkLaw.D.A19900030930
import DkLaw.D.A20230042429
import DkLaw.D.A20260067629

namespace DkLaw.C.B20180001305
open DkLaw

def extRefs_A19900030930_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A19900030930", "2", 1⟩, ⟨"Indledning (hjemmel)", "A19900030930", "2", 2⟩, ⟨"Indledning (hjemmel)", "A19900030930", "3", 0⟩, ⟨"Indledning (hjemmel)", "A19900030930", "4", 3⟩, ⟨"Indledning (hjemmel)", "A19900030930", "5", 2⟩]
def expectedExtFaults_A19900030930_0 : List ParaFault := []
theorem ext_verified_A19900030930_0 : checkExtParaRefsTo DkLaw.D.A19900030930.law extRefs_A19900030930_0 = expectedExtFaults_A19900030930_0 := by decide +kernel

def extRefs_A20230042429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230042429", "11", 1⟩]
def expectedExtFaults_A20230042429_0 : List ParaFault := []
theorem ext_verified_A20230042429_0 : checkExtParaRefsTo DkLaw.D.A20230042429.law extRefs_A20230042429_0 = expectedExtFaults_A20230042429_0 := by decide +kernel

def extRefs_A20260067629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260067629", "1", 3⟩]
def expectedExtFaults_A20260067629_0 : List ParaFault := []
theorem ext_verified_A20260067629_0 : checkExtParaRefsTo DkLaw.D.A20260067629.law extRefs_A20260067629_0 = expectedExtFaults_A20260067629_0 := by decide +kernel

end DkLaw.C.B20180001305
