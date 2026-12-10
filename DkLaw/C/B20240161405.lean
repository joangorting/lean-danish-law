import DkLaw.Basic
import DkLaw.D.A20260089629
import DkLaw.D.B20060074605

namespace DkLaw.C.B20240161405
open DkLaw

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 1", "A20260089629", "157 a", 6⟩, ⟨"§ 6", "A20260089629", "157 a", 6⟩, ⟨"Indledning (hjemmel)", "A20260089629", "157 a", 11⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := [⟨"§ 1", "A20260089629 § 157 a", "repealed_para"⟩, ⟨"§ 6", "A20260089629 § 157 a", "repealed_para"⟩, ⟨"Indledning (hjemmel)", "A20260089629 § 157 a", "repealed_para"⟩]
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

def extRefs_B20060074605_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "B20060074605", "2", 6⟩]
def expectedExtFaults_B20060074605_0 : List ParaFault := [⟨"§ 7, stk. 1", "B20060074605 § 2, stk. 6", "stk_out_of_range"⟩]
theorem ext_verified_B20060074605_0 : checkExtParaRefsTo DkLaw.D.B20060074605.law extRefs_B20060074605_0 = expectedExtFaults_B20060074605_0 := by decide +kernel

end DkLaw.C.B20240161405
