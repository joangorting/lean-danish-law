import DkLaw.Basic
import DkLaw.D.A20170097229
import DkLaw.D.A20260024229
import DkLaw.D.A20260068029

namespace DkLaw.C.B20160167705
open DkLaw

def extRefs_A20170097229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20170097229", "5", 0⟩, ⟨"§ 1, stk. 2", "A20170097229", "5", 0⟩, ⟨"§ 2", "A20170097229", "5", 0⟩, ⟨"§ 2", "A20170097229", "9", 0⟩, ⟨"§ 4", "A20170097229", "1", 0⟩, ⟨"§ 4", "A20170097229", "2", 0⟩, ⟨"Indledning (hjemmel)", "A20170097229", "9", 0⟩]
def expectedExtFaults_A20170097229_0 : List ParaFault := []
theorem ext_verified_A20170097229_0 : checkExtParaRefsTo DkLaw.D.A20170097229.law extRefs_A20170097229_0 = expectedExtFaults_A20170097229_0 := by decide +kernel

def extRefs_A20260024229_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20260024229", "2", 0⟩]
def expectedExtFaults_A20260024229_0 : List ParaFault := []
theorem ext_verified_A20260024229_0 : checkExtParaRefsTo DkLaw.D.A20260024229.law extRefs_A20260024229_0 = expectedExtFaults_A20260024229_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260068029", "9", 0⟩, ⟨"§ 3, stk. 1", "A20260068029", "9 b", 0⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

end DkLaw.C.B20160167705
