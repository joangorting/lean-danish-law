import DkLaw.Basic
import DkLaw.D.A20240001229
import DkLaw.D.A20240124329
import DkLaw.D.A20260043229
import DkLaw.D.A20260046829

namespace DkLaw.C.B20210264005
open DkLaw

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 23, stk. 3", "A20240001229", "8 h", 0⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := [⟨"§ 23, stk. 3", "A20240001229 § 8 h", "missing_para"⟩]
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

def extRefs_A20240124329_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20240124329", "15 c", 0⟩]
def expectedExtFaults_A20240124329_0 : List ParaFault := []
theorem ext_verified_A20240124329_0 : checkExtParaRefsTo DkLaw.D.A20240124329.law extRefs_A20240124329_0 = expectedExtFaults_A20240124329_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 2", "A20260043229", "5", 4⟩, ⟨"§ 11, stk. 2", "A20260043229", "157 a", 0⟩, ⟨"§ 11, stk. 2", "A20260043229", "157 b", 0⟩, ⟨"§ 26, stk. 1", "A20260043229", "157 a", 0⟩, ⟨"§ 26, stk. 1", "A20260043229", "157 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260043229", "50", 4⟩, ⟨"Indledning (hjemmel)", "A20260043229", "373", 4⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260046829_0 : List ExtParaRef := [⟨"§ 10, stk. 1", "A20260046829", "3", 1⟩, ⟨"§ 23, stk. 1", "A20260046829", "3", 1⟩, ⟨"§ 23, stk. 4", "A20260046829", "3", 1⟩, ⟨"§ 24, stk. 1", "A20260046829", "9", 0⟩, ⟨"§ 24, stk. 2", "A20260046829", "11", 0⟩]
def expectedExtFaults_A20260046829_0 : List ParaFault := []
theorem ext_verified_A20260046829_0 : checkExtParaRefsTo DkLaw.D.A20260046829.law extRefs_A20260046829_0 = expectedExtFaults_A20260046829_0 := by decide +kernel

end DkLaw.C.B20210264005
