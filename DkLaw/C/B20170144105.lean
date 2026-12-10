import DkLaw.Basic
import DkLaw.D.A20200135029
import DkLaw.D.A20240115029

namespace DkLaw.C.B20170144105
open DkLaw

def extRefs_A20200135029_0 : List ExtParaRef := [⟨"§ 22, stk. 4", "A20200135029", "4", 3⟩, ⟨"Indledning (hjemmel)", "A20200135029", "3", 3⟩]
def expectedExtFaults_A20200135029_0 : List ParaFault := []
theorem ext_verified_A20200135029_0 : checkExtParaRefsTo DkLaw.D.A20200135029.law extRefs_A20200135029_0 = expectedExtFaults_A20200135029_0 := by decide +kernel

def extRefs_A20240115029_0 : List ExtParaRef := [⟨"§ 20, stk. 5", "A20240115029", "12 c", 0⟩, ⟨"§ 20, stk. 5", "A20240115029", "12 a", 0⟩, ⟨"§ 20, stk. 5", "A20240115029", "12 c", 1⟩, ⟨"§ 20, stk. 5", "A20240115029", "12 c", 2⟩, ⟨"§ 20, stk. 5", "A20240115029", "12 e", 0⟩, ⟨"§ 21, stk. 3", "A20240115029", "12 c", 0⟩, ⟨"§ 21, stk. 3", "A20240115029", "12 a", 0⟩, ⟨"§ 21, stk. 3", "A20240115029", "12 c", 1⟩, ⟨"§ 21, stk. 3", "A20240115029", "12 c", 2⟩, ⟨"§ 21, stk. 3", "A20240115029", "12 e", 0⟩]
def expectedExtFaults_A20240115029_0 : List ParaFault := []
theorem ext_verified_A20240115029_0 : checkExtParaRefsTo DkLaw.D.A20240115029.law extRefs_A20240115029_0 = expectedExtFaults_A20240115029_0 := by decide +kernel

end DkLaw.C.B20170144105
