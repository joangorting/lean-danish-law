import DkLaw.Basic
import DkLaw.D.A20260068029
import DkLaw.D.A20260079329
import DkLaw.D.A20260097529

namespace DkLaw.C.A20190155030
open DkLaw

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 18", "A20260068029", "59 a", 0⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 1", "A20260079329", "23", 0⟩, ⟨"§ 1", "A20260079329", "24", 0⟩, ⟨"§ 1", "A20260079329", "23", 2⟩, ⟨"§ 1", "A20260079329", "25", 0⟩, ⟨"§ 2", "A20260079329", "22", 0⟩, ⟨"§ 2", "A20260079329", "26", 2⟩, ⟨"§ 3", "A20260079329", "25 b", 1⟩, ⟨"§ 3", "A20260079329", "25 b", 2⟩, ⟨"§ 3", "A20260079329", "25 b", 3⟩, ⟨"§ 3", "A20260079329", "25 b", 4⟩, ⟨"§ 3", "A20260079329", "25 b", 5⟩, ⟨"§ 3", "A20260079329", "25 b", 9⟩, ⟨"§ 3", "A20260079329", "25 b", 10⟩, ⟨"§ 3", "A20260079329", "23", 0⟩, ⟨"§ 3", "A20260079329", "24", 0⟩, ⟨"§ 3", "A20260079329", "23", 2⟩, ⟨"§ 3", "A20260079329", "25", 0⟩, ⟨"§ 4, stk. 2", "A20260079329", "25 b", 0⟩, ⟨"§ 4, stk. 2", "A20260079329", "22", 2⟩, ⟨"§ 4, stk. 3", "A20260079329", "22", 2⟩, ⟨"§ 4, stk. 3", "A20260079329", "25 b", 1⟩, ⟨"§ 4, stk. 3", "A20260079329", "25 b", 2⟩, ⟨"§ 4, stk. 3", "A20260079329", "25 b", 3⟩, ⟨"§ 4, stk. 3", "A20260079329", "25 b", 4⟩, ⟨"§ 4, stk. 3", "A20260079329", "25 b", 5⟩, ⟨"§ 4, stk. 3", "A20260079329", "25 b", 9⟩, ⟨"§ 4, stk. 3", "A20260079329", "25 b", 10⟩, ⟨"§ 4, stk. 5", "A20260079329", "22", 2⟩, ⟨"§ 4, stk. 5", "A20260079329", "22", 0⟩, ⟨"§ 4, stk. 5", "A20260079329", "25", 0⟩, ⟨"§ 5, stk. 1", "A20260079329", "25 b", 1⟩, ⟨"§ 5, stk. 1", "A20260079329", "25 b", 2⟩, ⟨"§ 5, stk. 1", "A20260079329", "25 b", 3⟩, ⟨"§ 5, stk. 1", "A20260079329", "25 b", 4⟩, ⟨"§ 5, stk. 1", "A20260079329", "25 b", 5⟩, ⟨"§ 5, stk. 1", "A20260079329", "22", 0⟩, ⟨"§ 5, stk. 1", "A20260079329", "25 b", 11⟩, ⟨"§ 6, stk. 2", "A20260079329", "22", 2⟩, ⟨"§ 11, stk. 1", "A20260079329", "22", 0⟩, ⟨"§ 11, stk. 1", "A20260079329", "25", 0⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := [⟨"§ 1", "A20260079329 § 23", "repealed_para"⟩, ⟨"§ 1", "A20260079329 § 24", "repealed_para"⟩, ⟨"§ 1", "A20260079329 § 23", "repealed_para"⟩, ⟨"§ 1", "A20260079329 § 25", "repealed_para"⟩, ⟨"§ 2", "A20260079329 § 22", "repealed_para"⟩, ⟨"§ 3", "A20260079329 § 23", "repealed_para"⟩, ⟨"§ 3", "A20260079329 § 24", "repealed_para"⟩, ⟨"§ 3", "A20260079329 § 23", "repealed_para"⟩, ⟨"§ 3", "A20260079329 § 25", "repealed_para"⟩, ⟨"§ 4, stk. 2", "A20260079329 § 22", "repealed_para"⟩, ⟨"§ 4, stk. 3", "A20260079329 § 22", "repealed_para"⟩, ⟨"§ 4, stk. 5", "A20260079329 § 22", "repealed_para"⟩, ⟨"§ 4, stk. 5", "A20260079329 § 22", "repealed_para"⟩, ⟨"§ 4, stk. 5", "A20260079329 § 25", "repealed_para"⟩, ⟨"§ 5, stk. 1", "A20260079329 § 22", "repealed_para"⟩, ⟨"§ 6, stk. 2", "A20260079329 § 22", "repealed_para"⟩, ⟨"§ 11, stk. 1", "A20260079329 § 22", "repealed_para"⟩, ⟨"§ 11, stk. 1", "A20260079329 § 25", "repealed_para"⟩]
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

def extRefs_A20260097529_0 : List ExtParaRef := [⟨"§ 16, stk. 2", "A20260097529", "25", 0⟩]
def expectedExtFaults_A20260097529_0 : List ParaFault := []
theorem ext_verified_A20260097529_0 : checkExtParaRefsTo DkLaw.D.A20260097529.law extRefs_A20260097529_0 = expectedExtFaults_A20260097529_0 := by decide +kernel

end DkLaw.C.A20190155030
