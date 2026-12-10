import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20170051129
import DkLaw.D.A20190077929

namespace DkLaw.C.A20190078629
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 34, stk. 2", "A20120010129", "2", 1⟩, ⟨"§ 34, stk. 3", "A20120010129", "9", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20170051129_0 : List ExtParaRef := [⟨"§ 32, stk. 2", "A20170051129", "10", 0⟩, ⟨"§ 32, stk. 2", "A20170051129", "19", 0⟩, ⟨"§ 32, stk. 2", "A20170051129", "25", 0⟩, ⟨"§ 32, stk. 2", "A20170051129", "21", 4⟩]
def expectedExtFaults_A20170051129_0 : List ParaFault := []
theorem ext_verified_A20170051129_0 : checkExtParaRefsTo DkLaw.D.A20170051129.law extRefs_A20170051129_0 = expectedExtFaults_A20170051129_0 := by decide +kernel

def extRefs_A20190077929_0 : List ExtParaRef := [⟨"§ 40, stk. 6", "A20190077929", "67", 6⟩, ⟨"§ 40, stk. 6", "A20190077929", "67", 7⟩, ⟨"§ 40, stk. 6", "A20190077929", "67", 8⟩, ⟨"§ 40, stk. 6", "A20190077929", "67", 9⟩, ⟨"§ 40, stk. 6", "A20190077929", "67", 10⟩, ⟨"§ 40, stk. 6", "A20190077929", "67", 11⟩, ⟨"§ 49, stk. 2", "A20190077929", "27", 0⟩]
def expectedExtFaults_A20190077929_0 : List ParaFault := []
theorem ext_verified_A20190077929_0 : checkExtParaRefsTo DkLaw.D.A20190077929.law extRefs_A20190077929_0 = expectedExtFaults_A20190077929_0 := by decide +kernel

end DkLaw.C.A20190078629
