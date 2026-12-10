import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20170001929
import DkLaw.D.A20200011429
import DkLaw.D.A20200014529
import DkLaw.D.A20250129429

namespace DkLaw.C.B20150183505
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 17, stk. 2", "A20140043329", "27", 7⟩, ⟨"Indledning (hjemmel)", "A20140043329", "1", 3⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20170001929_0 : List ExtParaRef := [⟨"§ 34, stk. 1", "A20170001929", "9", 1⟩, ⟨"§ 34, stk. 1", "A20170001929", "9", 2⟩, ⟨"§ 35, stk. 1", "A20170001929", "9", 2⟩, ⟨"§ 37, stk. 1", "A20170001929", "12", 0⟩, ⟨"§ 37, stk. 1", "A20170001929", "9", 1⟩]
def expectedExtFaults_A20170001929_0 : List ParaFault := []
theorem ext_verified_A20170001929_0 : checkExtParaRefsTo DkLaw.D.A20170001929.law extRefs_A20170001929_0 = expectedExtFaults_A20170001929_0 := by decide +kernel

def extRefs_A20200011429_0 : List ExtParaRef := [⟨"§ 34, stk. 1", "A20200011429", "9", 1⟩, ⟨"§ 34, stk. 1", "A20200011429", "9", 2⟩, ⟨"§ 35, stk. 1", "A20200011429", "9", 2⟩, ⟨"§ 37, stk. 1", "A20200011429", "9", 1⟩, ⟨"§ 37, stk. 1", "A20200011429", "9", 2⟩]
def expectedExtFaults_A20200011429_0 : List ParaFault := []
theorem ext_verified_A20200011429_0 : checkExtParaRefsTo DkLaw.D.A20200011429.law extRefs_A20200011429_0 = expectedExtFaults_A20200011429_0 := by decide +kernel

def extRefs_A20200014529_0 : List ExtParaRef := [⟨"§ 17, stk. 1", "A20200014529", "11", 0⟩, ⟨"§ 17, stk. 1", "A20200014529", "12", 0⟩, ⟨"§ 17, stk. 1", "A20200014529", "15", 0⟩, ⟨"§ 17, stk. 1", "A20200014529", "17", 0⟩]
def expectedExtFaults_A20200014529_0 : List ParaFault := []
theorem ext_verified_A20200014529_0 : checkExtParaRefsTo DkLaw.D.A20200014529.law extRefs_A20200014529_0 = expectedExtFaults_A20200014529_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 17, stk. 2", "A20250129429", "152", 0⟩, ⟨"§ 17, stk. 2", "A20250129429", "152 c", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.B20150183505
