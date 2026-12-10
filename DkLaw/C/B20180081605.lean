import DkLaw.Basic
import DkLaw.D.A20260089629
import DkLaw.D.B20240060505

namespace DkLaw.C.B20180081605
open DkLaw

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 8, stk. 2", "A20260089629", "168", 1⟩, ⟨"§ 10, stk. 1", "A20260089629", "142", 3⟩, ⟨"§ 10, stk. 1", "A20260089629", "11", 0⟩, ⟨"§ 10, stk. 1", "A20260089629", "12", 0⟩, ⟨"§ 10, stk. 2", "A20260089629", "168", 1⟩, ⟨"§ 17, stk. 1", "A20260089629", "86", 0⟩, ⟨"§ 17, stk. 1", "A20260089629", "82 a", 0⟩, ⟨"§ 17, stk. 1", "A20260089629", "87", 0⟩, ⟨"§ 20, stk. 4", "A20260089629", "89 a", 0⟩, ⟨"§ 25, stk. 3", "A20260089629", "168", 1⟩, ⟨"Indledning (hjemmel)", "A20260089629", "75", 2⟩, ⟨"Indledning (hjemmel)", "A20260089629", "170", 2⟩, ⟨"Indledning (hjemmel)", "A20260089629", "170", 3⟩, ⟨"Indledning (hjemmel)", "A20260089629", "170 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260089629", "171", 1⟩, ⟨"Indledning (hjemmel)", "A20260089629", "171", 3⟩, ⟨"Indledning (hjemmel)", "A20260089629", "171", 5⟩, ⟨"Indledning (hjemmel)", "A20260089629", "173", 1⟩, ⟨"Indledning (hjemmel)", "A20260089629", "173", 2⟩, ⟨"Indledning (hjemmel)", "A20260089629", "173", 3⟩, ⟨"Indledning (hjemmel)", "A20260089629", "174", 0⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

def extRefs_B20240060505_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "B20240060505", "4", 2⟩]
def expectedExtFaults_B20240060505_0 : List ParaFault := []
theorem ext_verified_B20240060505_0 : checkExtParaRefsTo DkLaw.D.B20240060505.law extRefs_B20240060505_0 = expectedExtFaults_B20240060505_0 := by decide +kernel

end DkLaw.C.B20180081605
