import DkLaw.Basic
import DkLaw.D.A20210272929
import DkLaw.D.A20250104629
import DkLaw.D.A20260038129
import DkLaw.D.A20260097629

namespace DkLaw.C.B20230159405
open DkLaw

def extRefs_A20210272929_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20210272929", "2 a", 0⟩, ⟨"§ 2, stk. 2", "A20210272929", "2 a", 0⟩]
def expectedExtFaults_A20210272929_0 : List ParaFault := []
theorem ext_verified_A20210272929_0 : checkExtParaRefsTo DkLaw.D.A20210272929.law extRefs_A20210272929_0 = expectedExtFaults_A20210272929_0 := by decide +kernel

def extRefs_A20250104629_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20250104629", "20", 4⟩, ⟨"§ 4, stk. 2", "A20250104629", "20", 4⟩, ⟨"§ 6, stk. 1", "A20250104629", "20", 4⟩, ⟨"§ 7, stk. 1", "A20250104629", "5", 2⟩, ⟨"§ 9, stk. 1", "A20250104629", "5", 2⟩, ⟨"Indledning (hjemmel)", "A20250104629", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20250104629", "5", 2⟩, ⟨"Indledning (hjemmel)", "A20250104629", "12 c", 8⟩, ⟨"Indledning (hjemmel)", "A20250104629", "20", 5⟩, ⟨"Indledning (hjemmel)", "A20250104629", "21", 4⟩, ⟨"Indledning (hjemmel)", "A20250104629", "22", 2⟩]
def expectedExtFaults_A20250104629_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20250104629 § 12 c", "repealed_para"⟩]
theorem ext_verified_A20250104629_0 : checkExtParaRefsTo DkLaw.D.A20250104629.law extRefs_A20250104629_0 = expectedExtFaults_A20250104629_0 := by decide +kernel

def extRefs_A20260038129_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20260038129", "24", 2⟩, ⟨"§ 7, stk. 1", "A20260038129", "33 a", 0⟩, ⟨"§ 10", "A20260038129", "66 k", 1⟩, ⟨"§ 10", "A20260038129", "66 t", 0⟩, ⟨"§ 10", "A20260038129", "67 a", 3⟩]
def expectedExtFaults_A20260038129_0 : List ParaFault := []
theorem ext_verified_A20260038129_0 : checkExtParaRefsTo DkLaw.D.A20260038129.law extRefs_A20260038129_0 = expectedExtFaults_A20260038129_0 := by decide +kernel

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260097629", "15", 0⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.B20230159405
