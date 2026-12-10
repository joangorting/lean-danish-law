import DkLaw.Basic
import DkLaw.D.A20160117829
import DkLaw.D.A20230038629
import DkLaw.D.A20260084229

namespace DkLaw.C.A20200088130
open DkLaw

def extRefs_A20160117829_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20160117829", "16", 1⟩, ⟨"§ 5, stk. 1", "A20160117829", "16 a", 0⟩]
def expectedExtFaults_A20160117829_0 : List ParaFault := []
theorem ext_verified_A20160117829_0 : checkExtParaRefsTo DkLaw.D.A20160117829.law extRefs_A20160117829_0 = expectedExtFaults_A20160117829_0 := by decide +kernel

def extRefs_A20230038629_0 : List ExtParaRef := [⟨"§ 11, stk. 3", "A20230038629", "6", 1⟩, ⟨"§ 11, stk. 3", "A20230038629", "7", 2⟩, ⟨"§ 11, stk. 3", "A20230038629", "7 a", 0⟩]
def expectedExtFaults_A20230038629_0 : List ParaFault := []
theorem ext_verified_A20230038629_0 : checkExtParaRefsTo DkLaw.D.A20230038629.law extRefs_A20230038629_0 = expectedExtFaults_A20230038629_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 7, stk. 3", "A20260084229", "33", 0⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.A20200088130
