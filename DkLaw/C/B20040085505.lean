import DkLaw.Basic
import DkLaw.D.A20220120329
import DkLaw.D.A20260064129
import DkLaw.D.A20260068029
import DkLaw.D.A20260095329

namespace DkLaw.C.B20040085505
open DkLaw

def extRefs_A20220120329_0 : List ExtParaRef := [⟨"§ 2, stk. 6", "A20220120329", "2", 0⟩, ⟨"§ 2, stk. 6", "A20220120329", "4", 0⟩, ⟨"§ 2, stk. 6", "A20220120329", "6", 0⟩, ⟨"§ 2, stk. 6", "A20220120329", "8", 0⟩, ⟨"§ 2, stk. 6", "A20220120329", "10", 0⟩, ⟨"§ 2, stk. 6", "A20220120329", "12", 0⟩, ⟨"§ 2, stk. 6", "A20220120329", "14", 0⟩]
def expectedExtFaults_A20220120329_0 : List ParaFault := [⟨"§ 2, stk. 6", "A20220120329 § 8", "repealed_para"⟩, ⟨"§ 2, stk. 6", "A20220120329 § 10", "repealed_para"⟩]
theorem ext_verified_A20220120329_0 : checkExtParaRefsTo DkLaw.D.A20220120329.law extRefs_A20220120329_0 = expectedExtFaults_A20220120329_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20260064129", "27", 0⟩, ⟨"§ 2, stk. 3", "A20260064129", "27 a", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := [⟨"§ 2, stk. 3", "A20260064129 § 27", "missing_para"⟩, ⟨"§ 2, stk. 3", "A20260064129 § 27 a", "missing_para"⟩]
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20260068029", "88", 0⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := [⟨"§ 2, stk. 3", "A20260068029 § 88", "repealed_para"⟩]
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 2, stk. 5", "A20260095329", "56 a", 4⟩, ⟨"§ 2, stk. 5", "A20260095329", "56 a", 5⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.B20040085505
