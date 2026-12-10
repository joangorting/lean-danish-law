import DkLaw.Basic
import DkLaw.D.A20120015130
import DkLaw.D.A20260089629

namespace DkLaw.C.B20130057805
open DkLaw

def extRefs_A20120015130_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20120015130", "4", 0⟩, ⟨"Indledning (hjemmel)", "A20120015130", "6", 2⟩, ⟨"Indledning (hjemmel)", "A20120015130", "7", 1⟩, ⟨"Indledning (hjemmel)", "A20120015130", "8", 6⟩, ⟨"Indledning (hjemmel)", "A20120015130", "10", 3⟩, ⟨"Indledning (hjemmel)", "A20120015130", "15", 2⟩]
def expectedExtFaults_A20120015130_0 : List ParaFault := []
theorem ext_verified_A20120015130_0 : checkExtParaRefsTo DkLaw.D.A20120015130.law extRefs_A20120015130_0 = expectedExtFaults_A20120015130_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 3, stk. 3", "A20260089629", "54", 1⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20130057805
