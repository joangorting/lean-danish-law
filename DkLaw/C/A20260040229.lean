import DkLaw.Basic
import DkLaw.D.A20140128430
import DkLaw.D.A20220070030
import DkLaw.D.A20240001229
import DkLaw.D.A20240116229
import DkLaw.D.A20250032129
import DkLaw.D.A20250033129
import DkLaw.D.A20260046429
import DkLaw.D.A20260046829
import DkLaw.D.A20260063929

namespace DkLaw.C.A20260040229
open DkLaw

def extRefs_A20140128430_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20140128430", "1", 0⟩]
def expectedExtFaults_A20140128430_0 : List ParaFault := []
theorem ext_verified_A20140128430_0 : checkExtParaRefsTo DkLaw.D.A20140128430.law extRefs_A20140128430_0 = expectedExtFaults_A20140128430_0 := by decide +kernel

def extRefs_A20220070030_0 : List ExtParaRef := [⟨"§ 135 a, stk. 3", "A20220070030", "23", 0⟩, ⟨"§ 138 a, stk. 1", "A20220070030", "16", 2⟩, ⟨"§ 138 a, stk. 2", "A20220070030", "16", 2⟩, ⟨"§ 138 a, stk. 2", "A20220070030", "20", 1⟩]
def expectedExtFaults_A20220070030_0 : List ParaFault := []
theorem ext_verified_A20220070030_0 : checkExtParaRefsTo DkLaw.D.A20220070030.law extRefs_A20220070030_0 = expectedExtFaults_A20220070030_0 := by decide +kernel

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 137 g, stk. 5", "A20240001229", "48", 0⟩, ⟨"§ 137 g, stk. 5", "A20240001229", "52", 0⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := []
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

def extRefs_A20240116229_0 : List ExtParaRef := [⟨"§ 135 a, stk. 2", "A20240116229", "135", 1⟩]
def expectedExtFaults_A20240116229_0 : List ParaFault := []
theorem ext_verified_A20240116229_0 : checkExtParaRefsTo DkLaw.D.A20240116229.law extRefs_A20240116229_0 = expectedExtFaults_A20240116229_0 := by decide +kernel

def extRefs_A20250032129_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20250032129", "2", 1⟩, ⟨"§ 77 a, stk. 1", "A20250032129", "60", 0⟩, ⟨"§ 99 a, stk. 15", "A20250032129", "75 a", 0⟩, ⟨"§ 99 b, stk. 5", "A20250032129", "75 a", 0⟩, ⟨"§ 99 b, stk. 6", "A20250032129", "75 a", 0⟩]
def expectedExtFaults_A20250032129_0 : List ParaFault := []
theorem ext_verified_A20250032129_0 : checkExtParaRefsTo DkLaw.D.A20250032129.law extRefs_A20250032129_0 = expectedExtFaults_A20250032129_0 := by decide +kernel

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"§ 7, stk. 3", "A20250033129", "143", 0⟩, ⟨"§ 35 a, stk. 1", "A20250033129", "206", 2⟩, ⟨"§ 35 a, stk. 1", "A20250033129", "214", 1⟩, ⟨"§ 35 a, stk. 2", "A20250033129", "206", 0⟩, ⟨"§ 35 a, stk. 2", "A20250033129", "215", 3⟩, ⟨"§ 99 a, stk. 15", "A20250033129", "149 a", 1⟩, ⟨"§ 99 b, stk. 5", "A20250033129", "149 a", 1⟩, ⟨"§ 99 b, stk. 6", "A20250033129", "149 a", 2⟩, ⟨"§ 99 b, stk. 6", "A20250033129", "149 a", 3⟩, ⟨"§ 107 a, stk. 1", "A20250033129", "155", 0⟩, ⟨"§ 107 a, stk. 1", "A20250033129", "198", 0⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := []
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

def extRefs_A20260046429_0 : List ExtParaRef := [⟨"§ 161 a, stk. 1", "A20260046429", "213", 1⟩, ⟨"§ 161 a, stk. 1", "A20260046429", "213", 2⟩, ⟨"§ 161 a, stk. 1", "A20260046429", "213", 3⟩, ⟨"§ 161 a, stk. 1", "A20260046429", "213", 4⟩, ⟨"§ 161 a, stk. 1", "A20260046429", "213", 5⟩, ⟨"§ 161 a, stk. 1", "A20260046429", "213", 8⟩, ⟨"§ 161 a, stk. 5", "A20260046429", "213", 5⟩]
def expectedExtFaults_A20260046429_0 : List ParaFault := []
theorem ext_verified_A20260046429_0 : checkExtParaRefsTo DkLaw.D.A20260046429.law extRefs_A20260046429_0 = expectedExtFaults_A20260046429_0 := by decide +kernel

def extRefs_A20260046829_0 : List ExtParaRef := [⟨"§ 99 a, stk. 13", "A20260046829", "3", 1⟩]
def expectedExtFaults_A20260046829_0 : List ParaFault := []
theorem ext_verified_A20260046829_0 : checkExtParaRefsTo DkLaw.D.A20260046829.law extRefs_A20260046829_0 = expectedExtFaults_A20260046829_0 := by decide +kernel

def extRefs_A20260063929_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260063929", "3", 0⟩, ⟨"§ 3, stk. 1", "A20260063929", "4", 0⟩, ⟨"§ 4, stk. 1", "A20260063929", "3", 0⟩, ⟨"§ 4, stk. 1", "A20260063929", "4", 0⟩, ⟨"§ 99 a, stk. 15", "A20260063929", "11", 1⟩, ⟨"§ 99 b, stk. 5", "A20260063929", "11", 1⟩, ⟨"§ 99 b, stk. 6", "A20260063929", "11", 2⟩, ⟨"§ 99 b, stk. 6", "A20260063929", "19", 0⟩]
def expectedExtFaults_A20260063929_0 : List ParaFault := []
theorem ext_verified_A20260063929_0 : checkExtParaRefsTo DkLaw.D.A20260063929.law extRefs_A20260063929_0 = expectedExtFaults_A20260063929_0 := by decide +kernel

end DkLaw.C.A20260040229
