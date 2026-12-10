import DkLaw.Basic
import DkLaw.D.A20180002929
import DkLaw.D.A20200135329
import DkLaw.D.A20240020929
import DkLaw.D.A20260001329

namespace DkLaw.C.B19940116705
open DkLaw

def extRefs_A20180002929_0 : List ExtParaRef := [⟨"§ 15, stk. 4", "A20180002929", "2", 2⟩]
def expectedExtFaults_A20180002929_0 : List ParaFault := []
theorem ext_verified_A20180002929_0 : checkExtParaRefsTo DkLaw.D.A20180002929.law extRefs_A20180002929_0 = expectedExtFaults_A20180002929_0 := by decide +kernel

def extRefs_A20200135329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20200135329", "9", 4⟩, ⟨"§ 1, stk. 1", "A20200135329", "9", 5⟩, ⟨"§ 1, stk. 1", "A20200135329", "9", 6⟩, ⟨"§ 1, stk. 1", "A20200135329", "9", 7⟩]
def expectedExtFaults_A20200135329_0 : List ParaFault := []
theorem ext_verified_A20200135329_0 : checkExtParaRefsTo DkLaw.D.A20200135329.law extRefs_A20200135329_0 = expectedExtFaults_A20200135329_0 := by decide +kernel

def extRefs_A20240020929_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20240020929", "47", 3⟩, ⟨"§ 4, stk. 1", "A20240020929", "47", 3⟩, ⟨"§ 4, stk. 2", "A20240020929", "47", 3⟩, ⟨"§ 4, stk. 3", "A20240020929", "47", 4⟩, ⟨"§ 4, stk. 4", "A20240020929", "47", 4⟩, ⟨"§ 16, stk. 2", "A20240020929", "63", 0⟩, ⟨"§ 17, stk. 3", "A20240020929", "66", 1⟩, ⟨"§ 17, stk. 4", "A20240020929", "66", 1⟩]
def expectedExtFaults_A20240020929_0 : List ParaFault := []
theorem ext_verified_A20240020929_0 : checkExtParaRefsTo DkLaw.D.A20240020929.law extRefs_A20240020929_0 = expectedExtFaults_A20240020929_0 := by decide +kernel

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 23, stk. 3", "A20260001329", "60", 0⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

end DkLaw.C.B19940116705
