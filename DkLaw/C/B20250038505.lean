import DkLaw.Basic
import DkLaw.D.A20140036229
import DkLaw.D.B20260058905

namespace DkLaw.C.B20250038505
open DkLaw

def extRefs_A20140036229_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20140036229", "2", 2⟩, ⟨"§ 2, stk. 2", "A20140036229", "2", 2⟩, ⟨"§ 3, stk. 1", "A20140036229", "2", 2⟩, ⟨"§ 4", "A20140036229", "2", 2⟩]
def expectedExtFaults_A20140036229_0 : List ParaFault := []
theorem ext_verified_A20140036229_0 : checkExtParaRefsTo DkLaw.D.A20140036229.law extRefs_A20140036229_0 = expectedExtFaults_A20140036229_0 := by decide +kernel

def extRefs_B20260058905_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "B20260058905", "36", 0⟩]
def expectedExtFaults_B20260058905_0 : List ParaFault := []
theorem ext_verified_B20260058905_0 : checkExtParaRefsTo DkLaw.D.B20260058905.law extRefs_B20260058905_0 = expectedExtFaults_B20260058905_0 := by decide +kernel

end DkLaw.C.B20250038505
