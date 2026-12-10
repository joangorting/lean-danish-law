import DkLaw.Basic
import DkLaw.D.A20050055330
import DkLaw.D.A20140091429
import DkLaw.D.A20230109329
import DkLaw.D.A20240116229
import DkLaw.D.A20250129829
import DkLaw.D.A20250140029
import DkLaw.D.A20260066929

namespace DkLaw.C.A20160158129
open DkLaw

def extRefs_A20050055330_0 : List ExtParaRef := [⟨"§ 718, stk. 1", "A20050055330", "3", 0⟩, ⟨"§ 718, stk. 1", "A20050055330", "4", 0⟩, ⟨"§ 718, stk. 1", "A20050055330", "6", 0⟩]
def expectedExtFaults_A20050055330_0 : List ParaFault := []
theorem ext_verified_A20050055330_0 : checkExtParaRefsTo DkLaw.D.A20050055330.law extRefs_A20050055330_0 = expectedExtFaults_A20050055330_0 := by decide +kernel

def extRefs_A20140091429_0 : List ExtParaRef := [⟨"§ 145, stk. 1", "A20140091429", "1", 0⟩, ⟨"§ 145, stk. 2", "A20140091429", "1", 0⟩, ⟨"§ 145, stk. 4", "A20140091429", "1", 0⟩]
def expectedExtFaults_A20140091429_0 : List ParaFault := []
theorem ext_verified_A20140091429_0 : checkExtParaRefsTo DkLaw.D.A20140091429.law extRefs_A20140091429_0 = expectedExtFaults_A20140091429_0 := by decide +kernel

def extRefs_A20230109329_0 : List ExtParaRef := [⟨"§ 701, stk. 2", "A20230109329", "2", 0⟩, ⟨"§ 701, stk. 2", "A20230109329", "3", 0⟩, ⟨"§ 701, stk. 2", "A20230109329", "45", 0⟩, ⟨"§ 701, stk. 2", "A20230109329", "46", 0⟩, ⟨"§ 701, stk. 2", "A20230109329", "48", 0⟩, ⟨"§ 701, stk. 2", "A20230109329", "49", 0⟩, ⟨"§ 701, stk. 2", "A20230109329", "55", 0⟩, ⟨"§ 701, stk. 2", "A20230109329", "26", 0⟩, ⟨"§ 701, stk. 2", "A20230109329", "51", 0⟩, ⟨"§ 701, stk. 2", "A20230109329", "52", 0⟩]
def expectedExtFaults_A20230109329_0 : List ParaFault := []
theorem ext_verified_A20230109329_0 : checkExtParaRefsTo DkLaw.D.A20230109329.law extRefs_A20230109329_0 = expectedExtFaults_A20230109329_0 := by decide +kernel

def extRefs_A20240116229_0 : List ExtParaRef := [⟨"§ 720, stk. 4", "A20240116229", "16", 0⟩, ⟨"§ 720, stk. 4", "A20240116229", "16 a", 0⟩, ⟨"§ 720, stk. 4", "A20240116229", "31", 0⟩, ⟨"§ 720, stk. 4", "A20240116229", "171", 0⟩, ⟨"§ 720, stk. 4", "A20240116229", "207", 1⟩]
def expectedExtFaults_A20240116229_0 : List ParaFault := [⟨"§ 720, stk. 4", "A20240116229 § 16", "repealed_para"⟩, ⟨"§ 720, stk. 4", "A20240116229 § 16 a", "repealed_para"⟩, ⟨"§ 720, stk. 4", "A20240116229 § 171", "repealed_para"⟩]
theorem ext_verified_A20240116229_0 : checkExtParaRefsTo DkLaw.D.A20240116229.law extRefs_A20240116229_0 = expectedExtFaults_A20240116229_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 734", "A20250129829", "528", 0⟩, ⟨"§ 734", "A20250129829", "532", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20250140029_0 : List ExtParaRef := [⟨"§ 336, stk. 2", "A20250140029", "10", 3⟩]
def expectedExtFaults_A20250140029_0 : List ParaFault := []
theorem ext_verified_A20250140029_0 : checkExtParaRefsTo DkLaw.D.A20250140029.law extRefs_A20250140029_0 = expectedExtFaults_A20250140029_0 := by decide +kernel

def extRefs_A20260066929_0 : List ExtParaRef := [⟨"§ 294", "A20260066929", "11", 0⟩, ⟨"§ 295, stk. 3", "A20260066929", "11", 1⟩]
def expectedExtFaults_A20260066929_0 : List ParaFault := []
theorem ext_verified_A20260066929_0 : checkExtParaRefsTo DkLaw.D.A20260066929.law extRefs_A20260066929_0 = expectedExtFaults_A20260066929_0 := by decide +kernel

end DkLaw.C.A20160158129
