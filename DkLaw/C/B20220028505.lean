import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20190016029
import DkLaw.D.B20220016205

namespace DkLaw.C.B20220028505
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 24, stk. 1", "A20120010129", "3", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20190016029_0 : List ExtParaRef := [⟨"§ 9", "A20190016029", "9 a", 1⟩, ⟨"§ 19", "A20190016029", "8", 1⟩, ⟨"§ 19", "A20190016029", "8", 2⟩, ⟨"§ 19", "A20190016029", "13", 1⟩, ⟨"§ 19", "A20190016029", "13", 2⟩]
def expectedExtFaults_A20190016029_0 : List ParaFault := [⟨"§ 9", "A20190016029 § 9 a", "missing_para"⟩]
theorem ext_verified_A20190016029_0 : checkExtParaRefsTo DkLaw.D.A20190016029.law extRefs_A20190016029_0 = expectedExtFaults_A20190016029_0 := by decide +kernel

def extRefs_B20220016205_0 : List ExtParaRef := [⟨"§ 10, stk. 2", "B20220016205", "23", 0⟩, ⟨"§ 23, stk. 1", "B20220016205", "29", 0⟩]
def expectedExtFaults_B20220016205_0 : List ParaFault := []
theorem ext_verified_B20220016205_0 : checkExtParaRefsTo DkLaw.D.B20220016205.law extRefs_B20220016205_0 = expectedExtFaults_B20220016205_0 := by decide +kernel

end DkLaw.C.B20220028505
