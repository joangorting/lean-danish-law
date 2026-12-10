import DkLaw.Basic
import DkLaw.D.A20240115029
import DkLaw.D.A20260011929

namespace DkLaw.C.B20100012205
open DkLaw

def extRefs_A20240115029_0 : List ExtParaRef := [⟨"§ 13, stk. 2", "A20240115029", "6", 1⟩, ⟨"§ 13, stk. 2", "A20240115029", "8", 1⟩, ⟨"§ 13, stk. 2", "A20240115029", "8", 2⟩, ⟨"§ 13, stk. 2", "A20240115029", "9", 0⟩, ⟨"§ 13, stk. 2", "A20240115029", "12 c", 2⟩, ⟨"§ 13, stk. 2", "A20240115029", "12 e", 0⟩, ⟨"§ 13, stk. 3", "A20240115029", "19", 0⟩]
def expectedExtFaults_A20240115029_0 : List ParaFault := []
theorem ext_verified_A20240115029_0 : checkExtParaRefsTo DkLaw.D.A20240115029.law extRefs_A20240115029_0 = expectedExtFaults_A20240115029_0 := by decide +kernel

def extRefs_A20260011929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260011929", "8", 1⟩, ⟨"Indledning (hjemmel)", "A20260011929", "8", 2⟩]
def expectedExtFaults_A20260011929_0 : List ParaFault := []
theorem ext_verified_A20260011929_0 : checkExtParaRefsTo DkLaw.D.A20260011929.law extRefs_A20260011929_0 = expectedExtFaults_A20260011929_0 := by decide +kernel

end DkLaw.C.B20100012205
