import DkLaw.Basic
import DkLaw.D.A20200014529
import DkLaw.D.A20210128429
import DkLaw.D.A20230001229
import DkLaw.D.A20250033129
import DkLaw.D.A20250129429
import DkLaw.D.A20260043229
import DkLaw.D.A20260046429

namespace DkLaw.C.A20260042729
open DkLaw

def extRefs_A20200014529_0 : List ExtParaRef := [⟨"§ 101, stk. 3", "A20200014529", "30", 0⟩, ⟨"§ 105, stk. 4", "A20200014529", "30", 0⟩]
def expectedExtFaults_A20200014529_0 : List ParaFault := []
theorem ext_verified_A20200014529_0 : checkExtParaRefsTo DkLaw.D.A20200014529.law extRefs_A20200014529_0 = expectedExtFaults_A20200014529_0 := by decide +kernel

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 94, stk. 3", "A20210128429", "20", 0⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20230001229_0 : List ExtParaRef := [⟨"§ 53, stk. 2", "A20230001229", "35", 0⟩]
def expectedExtFaults_A20230001229_0 : List ParaFault := []
theorem ext_verified_A20230001229_0 : checkExtParaRefsTo DkLaw.D.A20230001229.law extRefs_A20230001229_0 = expectedExtFaults_A20230001229_0 := by decide +kernel

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"§ 16, stk. 1", "A20250033129", "24", 0⟩, ⟨"§ 16, stk. 1", "A20250033129", "27", 0⟩, ⟨"§ 73, stk. 1", "A20250033129", "133", 0⟩, ⟨"§ 73, stk. 1", "A20250033129", "144", 0⟩, ⟨"§ 73, stk. 1", "A20250033129", "149", 0⟩, ⟨"§ 73, stk. 1", "A20250033129", "74", 0⟩, ⟨"§ 73, stk. 1", "A20250033129", "78", 5⟩, ⟨"§ 73, stk. 1", "A20250033129", "193", 0⟩, ⟨"§ 73, stk. 1", "A20250033129", "199", 1⟩, ⟨"§ 73, stk. 1", "A20250033129", "199", 2⟩, ⟨"§ 73, stk. 1", "A20250033129", "199", 3⟩, ⟨"§ 73, stk. 1", "A20250033129", "199", 4⟩, ⟨"§ 73, stk. 1", "A20250033129", "199", 5⟩, ⟨"§ 73, stk. 1", "A20250033129", "199", 6⟩, ⟨"§ 73, stk. 1", "A20250033129", "199", 7⟩, ⟨"§ 73, stk. 1", "A20250033129", "199", 11⟩, ⟨"§ 73, stk. 1", "A20250033129", "194", 0⟩, ⟨"§ 73, stk. 2", "A20250033129", "133", 0⟩, ⟨"§ 74", "A20250033129", "150", 0⟩, ⟨"§ 74", "A20250033129", "152", 0⟩, ⟨"§ 76, stk. 1", "A20250033129", "237", 0⟩, ⟨"§ 76, stk. 1", "A20250033129", "253", 0⟩, ⟨"§ 76, stk. 2", "A20250033129", "236", 0⟩, ⟨"§ 77, stk. 1", "A20250033129", "254", 0⟩, ⟨"§ 77, stk. 1", "A20250033129", "270", 0⟩, ⟨"§ 77, stk. 2", "A20250033129", "254", 1⟩, ⟨"§ 77, stk. 3", "A20250033129", "254", 2⟩, ⟨"§ 79, stk. 5", "A20250033129", "221", 0⟩, ⟨"§ 79, stk. 5", "A20250033129", "223", 0⟩, ⟨"§ 79, stk. 5", "A20250033129", "224", 0⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := [⟨"§ 73, stk. 1", "A20250033129 § 78, stk. 5", "stk_out_of_range"⟩, ⟨"§ 73, stk. 1", "A20250033129 § 199, stk. 3", "stk_out_of_range"⟩, ⟨"§ 73, stk. 1", "A20250033129 § 199, stk. 4", "stk_out_of_range"⟩, ⟨"§ 73, stk. 1", "A20250033129 § 199, stk. 5", "stk_out_of_range"⟩, ⟨"§ 73, stk. 1", "A20250033129 § 199, stk. 6", "stk_out_of_range"⟩, ⟨"§ 73, stk. 1", "A20250033129 § 199, stk. 7", "stk_out_of_range"⟩, ⟨"§ 73, stk. 1", "A20250033129 § 199, stk. 11", "stk_out_of_range"⟩]
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 10, stk. 2", "A20250129429", "75", 1⟩, ⟨"§ 10, stk. 2", "A20250129429", "76 a", 5⟩, ⟨"§ 103, stk. 1", "A20250129429", "152", 0⟩, ⟨"§ 103, stk. 1", "A20250129429", "152 e", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 97, stk. 2", "A20260043229", "345", 12⟩, ⟨"§ 101, stk. 5", "A20260043229", "97", 2⟩, ⟨"§ 101, stk. 5", "A20260043229", "345", 12⟩, ⟨"§ 105, stk. 1", "A20260043229", "97", 2⟩, ⟨"§ 105, stk. 1", "A20260043229", "345", 12⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := [⟨"§ 101, stk. 5", "A20260043229 § 97", "repealed_para"⟩, ⟨"§ 105, stk. 1", "A20260043229 § 97", "repealed_para"⟩]
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260046429_0 : List ExtParaRef := [⟨"§ 103, stk. 1", "A20260046429", "213", 1⟩, ⟨"§ 103, stk. 1", "A20260046429", "213", 2⟩, ⟨"§ 103, stk. 1", "A20260046429", "213", 3⟩, ⟨"§ 103, stk. 1", "A20260046429", "213", 4⟩, ⟨"§ 103, stk. 1", "A20260046429", "213", 5⟩, ⟨"§ 103, stk. 1", "A20260046429", "213", 8⟩]
def expectedExtFaults_A20260046429_0 : List ParaFault := []
theorem ext_verified_A20260046429_0 : checkExtParaRefsTo DkLaw.D.A20260046429.law extRefs_A20260046429_0 = expectedExtFaults_A20260046429_0 := by decide +kernel

end DkLaw.C.A20260042729
