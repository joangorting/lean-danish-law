import DkLaw.Basic
import DkLaw.D.A20230068229
import DkLaw.D.A20260089629

namespace DkLaw.C.B20220071505
open DkLaw

def extRefs_A20230068229_0 : List ExtParaRef := [⟨"§ 1, stk. 5", "A20230068229", "2 e", 0⟩, ⟨"Indledning (hjemmel)", "A20230068229", "2 b", 4⟩, ⟨"Indledning (hjemmel)", "A20230068229", "2 b", 5⟩, ⟨"Indledning (hjemmel)", "A20230068229", "2 c", 4⟩, ⟨"Indledning (hjemmel)", "A20230068229", "2 d", 1⟩, ⟨"Indledning (hjemmel)", "A20230068229", "2 e", 2⟩, ⟨"Indledning (hjemmel)", "A20230068229", "6", 3⟩]
def expectedExtFaults_A20230068229_0 : List ParaFault := []
theorem ext_verified_A20230068229_0 : checkExtParaRefsTo DkLaw.D.A20230068229.law extRefs_A20230068229_0 = expectedExtFaults_A20230068229_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 11, stk. 3", "A20260089629", "202 a", 0⟩, ⟨"§ 15", "A20260089629", "202 b", 0⟩, ⟨"§ 15", "A20260089629", "202 c", 0⟩, ⟨"Indledning (hjemmel)", "A20260089629", "202 b", 2⟩, ⟨"Indledning (hjemmel)", "A20260089629", "202 b", 3⟩, ⟨"Indledning (hjemmel)", "A20260089629", "202 c", 2⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20220071505
