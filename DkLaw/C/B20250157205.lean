import DkLaw.Basic
import DkLaw.D.A20210112229
import DkLaw.D.A20260089629

namespace DkLaw.C.B20250157205
open DkLaw

def extRefs_A20210112229_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20210112229", "5", 1⟩]
def expectedExtFaults_A20210112229_0 : List ParaFault := []
theorem ext_verified_A20210112229_0 : checkExtParaRefsTo DkLaw.D.A20210112229.law extRefs_A20210112229_0 = expectedExtFaults_A20210112229_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260089629", "53", 0⟩, ⟨"§ 1, stk. 2", "A20260089629", "6", 0⟩, ⟨"§ 1, stk. 2", "A20260089629", "53 a", 0⟩, ⟨"§ 10, stk. 1", "A20260089629", "42 a", 0⟩, ⟨"§ 10, stk. 1", "A20260089629", "41", 2⟩, ⟨"§ 14, stk. 1", "A20260089629", "43", 1⟩, ⟨"§ 14, stk. 1", "A20260089629", "44", 0⟩, ⟨"Indledning (hjemmel)", "A20260089629", "42 c", 0⟩, ⟨"Indledning (hjemmel)", "A20260089629", "53", 6⟩, ⟨"Indledning (hjemmel)", "A20260089629", "53", 7⟩, ⟨"Indledning (hjemmel)", "A20260089629", "53 a", 0⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20250157205
