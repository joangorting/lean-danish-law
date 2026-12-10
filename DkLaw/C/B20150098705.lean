import DkLaw.Basic
import DkLaw.D.A20260064129
import DkLaw.D.A20260089629

namespace DkLaw.C.B20150098705
open DkLaw

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260064129", "83", 0⟩, ⟨"§ 1, stk. 1", "A20260064129", "85", 0⟩, ⟨"§ 1, stk. 1", "A20260064129", "95", 0⟩, ⟨"§ 1, stk. 1", "A20260064129", "96", 0⟩, ⟨"§ 3, stk. 2", "A20260064129", "83", 0⟩, ⟨"§ 3, stk. 2", "A20260064129", "85", 0⟩, ⟨"§ 3, stk. 2", "A20260064129", "95", 0⟩, ⟨"§ 3, stk. 2", "A20260064129", "96", 0⟩, ⟨"§ 4, stk. 1", "A20260064129", "83", 0⟩, ⟨"§ 4, stk. 1", "A20260064129", "85", 0⟩, ⟨"§ 4, stk. 1", "A20260064129", "95", 0⟩, ⟨"§ 4, stk. 1", "A20260064129", "96", 0⟩, ⟨"§ 4, stk. 2", "A20260064129", "83", 0⟩, ⟨"§ 4, stk. 2", "A20260064129", "85", 0⟩, ⟨"§ 4, stk. 2", "A20260064129", "95", 0⟩, ⟨"§ 4, stk. 2", "A20260064129", "96", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260089629", "79", 1⟩, ⟨"§ 4, stk. 1", "A20260089629", "79", 1⟩, ⟨"Indledning (hjemmel)", "A20260089629", "205 d", 2⟩, ⟨"Indledning (hjemmel)", "A20260089629", "240 a", 3⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20150098705
