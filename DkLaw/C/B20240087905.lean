import DkLaw.Basic
import DkLaw.D.A20230033929
import DkLaw.D.A20230068229
import DkLaw.D.A20260089629

namespace DkLaw.C.B20240087905
open DkLaw

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"§ 4", "A20230033929", "7", 1⟩, ⟨"§ 4", "A20230033929", "39", 1⟩, ⟨"§ 19, stk. 1", "A20230033929", "43 b", 1⟩, ⟨"§ 21, stk. 1", "A20230033929", "43 c", 1⟩, ⟨"Indledning (hjemmel)", "A20230033929", "43 b", 3⟩, ⟨"Indledning (hjemmel)", "A20230033929", "43 c", 3⟩, ⟨"Indledning (hjemmel)", "A20230033929", "104", 3⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := []
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

def extRefs_A20230068229_0 : List ExtParaRef := [⟨"§ 6", "A20230068229", "5 b", 5⟩, ⟨"§ 9, stk. 1", "A20230068229", "5 b", 5⟩, ⟨"§ 9, stk. 5", "A20230068229", "5 b", 5⟩, ⟨"§ 10, stk. 1", "A20230068229", "5 b", 5⟩, ⟨"§ 13", "A20230068229", "5 b", 5⟩, ⟨"§ 15", "A20230068229", "5 b", 5⟩, ⟨"§ 16, stk. 1", "A20230068229", "5 b", 5⟩, ⟨"§ 19, stk. 2", "A20230068229", "2 b", 1⟩, ⟨"§ 19, stk. 3", "A20230068229", "5 b", 5⟩, ⟨"§ 19, stk. 3", "A20230068229", "2 b", 1⟩, ⟨"§ 19, stk. 4", "A20230068229", "2 b", 3⟩, ⟨"§ 21, stk. 2", "A20230068229", "2 c", 1⟩, ⟨"§ 21, stk. 3", "A20230068229", "5 b", 5⟩, ⟨"§ 21, stk. 3", "A20230068229", "5 b", 1⟩, ⟨"§ 21, stk. 3", "A20230068229", "2 c", 1⟩, ⟨"§ 21, stk. 4", "A20230068229", "2 c", 2⟩, ⟨"Indledning (hjemmel)", "A20230068229", "2 b", 4⟩, ⟨"Indledning (hjemmel)", "A20230068229", "2 b", 5⟩, ⟨"Indledning (hjemmel)", "A20230068229", "2 c", 4⟩, ⟨"Indledning (hjemmel)", "A20230068229", "6", 3⟩]
def expectedExtFaults_A20230068229_0 : List ParaFault := []
theorem ext_verified_A20230068229_0 : checkExtParaRefsTo DkLaw.D.A20230068229.law extRefs_A20230068229_0 = expectedExtFaults_A20230068229_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 11, stk. 1", "A20260089629", "73 i", 1⟩, ⟨"Indledning (hjemmel)", "A20260089629", "73 i", 2⟩, ⟨"Indledning (hjemmel)", "A20260089629", "202 a", 5⟩, ⟨"Indledning (hjemmel)", "A20260089629", "202 a", 6⟩, ⟨"Indledning (hjemmel)", "A20260089629", "202 a", 7⟩, ⟨"Indledning (hjemmel)", "A20260089629", "202 a", 8⟩, ⟨"Indledning (hjemmel)", "A20260089629", "202 c", 2⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20240087905
