import DkLaw.Basic
import DkLaw.D.A20230033929
import DkLaw.D.A20260089629
import DkLaw.D.B20180082305

namespace DkLaw.C.B20230099305
open DkLaw

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"§ 1", "A20230033929", "77", 1⟩, ⟨"§ 1", "A20230033929", "60", 2⟩, ⟨"§ 1", "A20230033929", "60", 3⟩, ⟨"§ 4, stk. 1", "A20230033929", "77", 1⟩, ⟨"§ 4, stk. 1", "A20230033929", "78", 3⟩, ⟨"§ 7, stk. 1", "A20230033929", "60", 2⟩, ⟨"Indledning (hjemmel)", "A20230033929", "77", 2⟩, ⟨"Indledning (hjemmel)", "A20230033929", "78", 1⟩, ⟨"Indledning (hjemmel)", "A20230033929", "78", 2⟩, ⟨"Indledning (hjemmel)", "A20230033929", "78", 4⟩, ⟨"Indledning (hjemmel)", "A20230033929", "80", 2⟩, ⟨"Indledning (hjemmel)", "A20230033929", "80", 3⟩, ⟨"Indledning (hjemmel)", "A20230033929", "81", 3⟩, ⟨"Indledning (hjemmel)", "A20230033929", "82", 2⟩, ⟨"Indledning (hjemmel)", "A20230033929", "104", 3⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := []
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 2", "A20260089629", "150", 0⟩, ⟨"§ 7, stk. 1", "A20260089629", "150", 0⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

def extRefs_B20180082305_0 : List ExtParaRef := [⟨"§ 1", "B20180082305", "6", 0⟩, ⟨"§ 1", "B20180082305", "5", 0⟩]
def expectedExtFaults_B20180082305_0 : List ParaFault := []
theorem ext_verified_B20180082305_0 : checkExtParaRefsTo DkLaw.D.B20180082305.law extRefs_B20180082305_0 = expectedExtFaults_B20180082305_0 := by decide +kernel

end DkLaw.C.B20230099305
