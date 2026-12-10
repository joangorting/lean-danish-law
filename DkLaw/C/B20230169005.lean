import DkLaw.Basic
import DkLaw.D.A20260024229
import DkLaw.D.A20260064229
import DkLaw.D.B20260058905

namespace DkLaw.C.B20230169005
open DkLaw

def extRefs_A20260024229_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260024229", "2", 0⟩]
def expectedExtFaults_A20260024229_0 : List ParaFault := []
theorem ext_verified_A20260024229_0 : checkExtParaRefsTo DkLaw.D.A20260024229.law extRefs_A20260024229_0 = expectedExtFaults_A20260024229_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260064229", "89", 0⟩, ⟨"§ 2, stk. 1", "A20260064229", "53", 0⟩, ⟨"§ 2, stk. 1", "A20260064229", "54", 0⟩, ⟨"§ 2, stk. 1", "A20260064229", "43", 1⟩, ⟨"§ 2, stk. 1", "A20260064229", "57", 1⟩, ⟨"§ 2, stk. 1", "A20260064229", "58", 1⟩, ⟨"§ 2, stk. 1", "A20260064229", "42", 1⟩, ⟨"§ 2, stk. 1", "A20260064229", "17", 2⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

def extRefs_B20260058905_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "B20260058905", "32", 0⟩]
def expectedExtFaults_B20260058905_0 : List ParaFault := []
theorem ext_verified_B20260058905_0 : checkExtParaRefsTo DkLaw.D.B20260058905.law extRefs_B20260058905_0 = expectedExtFaults_B20260058905_0 := by decide +kernel

end DkLaw.C.B20230169005
