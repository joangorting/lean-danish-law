import DkLaw.Basic
import DkLaw.D.A20210112229
import DkLaw.D.A20260089629

namespace DkLaw.C.B20140095705
open DkLaw

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20210112229", "50", 0⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 1, stk. 4", "A20260089629", "109", 0⟩, ⟨"§ 1, stk. 4", "A20260089629", "110", 0⟩, ⟨"§ 1, stk. 4", "A20260089629", "111", 0⟩, ⟨"§ 2, stk. 1", "A20260089629", "110", 0⟩, ⟨"§ 2, stk. 1", "A20260089629", "111", 0⟩, ⟨"§ 2, stk. 4", "A20260089629", "110", 0⟩, ⟨"§ 2, stk. 4", "A20260089629", "111", 0⟩, ⟨"§ 3, stk. 1", "A20260089629", "110", 0⟩, ⟨"§ 3, stk. 1", "A20260089629", "111", 0⟩, ⟨"§ 4, stk. 1", "A20260089629", "110", 0⟩, ⟨"§ 4, stk. 1", "A20260089629", "111", 0⟩, ⟨"§ 4, stk. 2", "A20260089629", "110", 0⟩, ⟨"§ 4, stk. 2", "A20260089629", "111", 0⟩, ⟨"§ 5", "A20260089629", "113", 0⟩, ⟨"§ 6", "A20260089629", "108", 2⟩, ⟨"§ 7", "A20260089629", "115", 0⟩, ⟨"Indledning (hjemmel)", "A20260089629", "112", 4⟩, ⟨"Indledning (hjemmel)", "A20260089629", "114", 0⟩, ⟨"Indledning (hjemmel)", "A20260089629", "117", 0⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20140095705
