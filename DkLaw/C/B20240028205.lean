import DkLaw.Basic
import DkLaw.D.A20210028530
import DkLaw.D.A20260089629

namespace DkLaw.C.B20240028205
open DkLaw

def extRefs_A20210028530_0 : List ExtParaRef := [⟨"§ 1", "A20210028530", "51", 0⟩, ⟨"§ 3, stk. 3", "A20210028530", "12", 0⟩, ⟨"§ 3, stk. 3", "A20210028530", "22", 0⟩, ⟨"§ 3, stk. 3", "A20210028530", "44", 0⟩, ⟨"§ 3, stk. 3", "A20210028530", "51", 0⟩, ⟨"§ 7, stk. 2", "A20210028530", "44", 0⟩, ⟨"§ 12, stk. 1", "A20210028530", "51", 0⟩]
def expectedExtFaults_A20210028530_0 : List ParaFault := []
theorem ext_verified_A20210028530_0 : checkExtParaRefsTo DkLaw.D.A20210028530.law extRefs_A20210028530_0 = expectedExtFaults_A20210028530_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20260089629", "222", 1⟩, ⟨"§ 3, stk. 2", "A20260089629", "222", 2⟩, ⟨"§ 3, stk. 3", "A20260089629", "213", 0⟩, ⟨"§ 3, stk. 3", "A20260089629", "220", 0⟩, ⟨"§ 4", "A20260089629", "222", 2⟩, ⟨"§ 4", "A20260089629", "2", 0⟩, ⟨"Indledning (hjemmel)", "A20260089629", "222", 3⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20240028205
