import DkLaw.Basic
import DkLaw.D.A20260043229
import DkLaw.D.A20260045329
import DkLaw.D.A20260095329

namespace DkLaw.C.B20240084005
open DkLaw

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 1", "A20260043229", "1", 1⟩, ⟨"§ 1", "A20260043229", "5", 1⟩, ⟨"§ 1", "A20260043229", "7", 0⟩, ⟨"§ 1", "A20260043229", "30", 0⟩, ⟨"§ 1", "A20260043229", "31", 0⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260045329_0 : List ExtParaRef := [⟨"§ 18, stk. 1", "A20260045329", "13", 0⟩, ⟨"§ 18, stk. 4", "A20260045329", "13", 0⟩]
def expectedExtFaults_A20260045329_0 : List ParaFault := []
theorem ext_verified_A20260045329_0 : checkExtParaRefsTo DkLaw.D.A20260045329.law extRefs_A20260045329_0 = expectedExtFaults_A20260045329_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 2", "A20260095329", "9", 1⟩, ⟨"§ 2", "A20260095329", "9 c", 1⟩, ⟨"§ 3", "A20260095329", "9", 4⟩, ⟨"§ 3", "A20260095329", "9 c", 1⟩, ⟨"§ 4, stk. 1", "A20260095329", "9", 4⟩, ⟨"§ 4, stk. 1", "A20260095329", "9 c", 1⟩, ⟨"§ 6, stk. 1", "A20260095329", "9", 1⟩, ⟨"§ 6, stk. 1", "A20260095329", "9 c", 1⟩, ⟨"§ 7, stk. 1", "A20260095329", "9", 1⟩, ⟨"§ 7, stk. 1", "A20260095329", "9 c", 1⟩, ⟨"§ 7, stk. 6", "A20260095329", "9", 4⟩, ⟨"§ 8", "A20260095329", "9", 4⟩, ⟨"§ 8", "A20260095329", "9 c", 1⟩, ⟨"§ 14, stk. 1", "A20260095329", "9", 1⟩, ⟨"§ 14, stk. 1", "A20260095329", "9 c", 1⟩, ⟨"§ 14, stk. 1", "A20260095329", "9", 34⟩, ⟨"§ 15, stk. 1", "A20260095329", "9", 1⟩, ⟨"§ 15, stk. 1", "A20260095329", "9 c", 1⟩, ⟨"§ 15, stk. 1", "A20260095329", "9", 35⟩, ⟨"§ 20, stk. 4", "A20260095329", "9", 1⟩, ⟨"§ 20, stk. 4", "A20260095329", "9 c", 1⟩, ⟨"§ 20, stk. 6", "A20260095329", "9", 4⟩, ⟨"§ 20, stk. 6", "A20260095329", "9 c", 1⟩, ⟨"Indledning (hjemmel)", "A20260095329", "9", 42⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.B20240084005
