import DkLaw.Basic
import DkLaw.D.A20180170530
import DkLaw.D.A20250129829
import DkLaw.D.A20260024229
import DkLaw.D.A20260064229
import DkLaw.D.A20260068029

namespace DkLaw.C.A20240100629
open DkLaw

def extRefs_A20180170530_0 : List ExtParaRef := [⟨"§ 2, stk. 5", "A20180170530", "14", 0⟩, ⟨"§ 2, stk. 5", "A20180170530", "15", 0⟩, ⟨"§ 2, stk. 5", "A20180170530", "17", 0⟩]
def expectedExtFaults_A20180170530_0 : List ParaFault := []
theorem ext_verified_A20180170530_0 : checkExtParaRefsTo DkLaw.D.A20180170530.law extRefs_A20180170530_0 = expectedExtFaults_A20180170530_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 18, stk. 1", "A20250129829", "765", 0⟩, ⟨"§ 18, stk. 1", "A20250129829", "771", 0⟩, ⟨"§ 18, stk. 1", "A20250129829", "772", 1⟩, ⟨"§ 18, stk. 1", "A20250129829", "772", 2⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260024229_0 : List ExtParaRef := [⟨"§ 21, stk. 1", "A20260024229", "2", 0⟩, ⟨"§ 22", "A20260024229", "2", 0⟩]
def expectedExtFaults_A20260024229_0 : List ParaFault := []
theorem ext_verified_A20260024229_0 : checkExtParaRefsTo DkLaw.D.A20260024229.law extRefs_A20260024229_0 = expectedExtFaults_A20260024229_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260064229", "43", 1⟩, ⟨"§ 2, stk. 2", "A20260064229", "43", 1⟩, ⟨"§ 2, stk. 4", "A20260064229", "43", 1⟩, ⟨"§ 3, stk. 1", "A20260064229", "43", 1⟩, ⟨"§ 4, stk. 1", "A20260064229", "43", 1⟩, ⟨"§ 4, stk. 2", "A20260064229", "43", 1⟩, ⟨"§ 4, stk. 4", "A20260064229", "43", 1⟩, ⟨"§ 4 a", "A20260064229", "43", 1⟩, ⟨"§ 5, stk. 1", "A20260064229", "43", 1⟩, ⟨"§ 6, stk. 1", "A20260064229", "43", 1⟩, ⟨"§ 7, stk. 1", "A20260064229", "43", 1⟩, ⟨"§ 8", "A20260064229", "43", 1⟩, ⟨"§ 9, stk. 1", "A20260064229", "43", 1⟩, ⟨"§ 9, stk. 3", "A20260064229", "43", 1⟩, ⟨"§ 9, stk. 4", "A20260064229", "43", 1⟩, ⟨"§ 9, stk. 5", "A20260064229", "43", 1⟩, ⟨"§ 10", "A20260064229", "43", 1⟩, ⟨"§ 11, stk. 1", "A20260064229", "43", 1⟩, ⟨"§ 11, stk. 4", "A20260064229", "143", 1⟩, ⟨"§ 11, stk. 4", "A20260064229", "143", 2⟩, ⟨"§ 14, stk. 1", "A20260064229", "43", 1⟩, ⟨"§ 15, stk. 1", "A20260064229", "43", 1⟩, ⟨"§ 15, stk. 3", "A20260064229", "143", 1⟩, ⟨"§ 15, stk. 3", "A20260064229", "143", 2⟩, ⟨"§ 15 a, stk. 1", "A20260064229", "43", 1⟩, ⟨"§ 15 b", "A20260064229", "43", 1⟩, ⟨"§ 16, stk. 1", "A20260064229", "43", 1⟩, ⟨"§ 16, stk. 2", "A20260064229", "43", 1⟩, ⟨"§ 16, stk. 3", "A20260064229", "43", 1⟩, ⟨"§ 16, stk. 6", "A20260064229", "43", 1⟩, ⟨"§ 16, stk. 7", "A20260064229", "43", 1⟩, ⟨"§ 16 a", "A20260064229", "43", 1⟩, ⟨"§ 16 b, stk. 1", "A20260064229", "43", 1⟩, ⟨"§ 16 b, stk. 2", "A20260064229", "43", 1⟩, ⟨"§ 16 c, stk. 1", "A20260064229", "43", 3⟩, ⟨"§ 17, stk. 1", "A20260064229", "43", 1⟩, ⟨"§ 18, stk. 1", "A20260064229", "43", 1⟩, ⟨"§ 19, stk. 1", "A20260064229", "43", 1⟩, ⟨"§ 21, stk. 3", "A20260064229", "43", 1⟩, ⟨"§ 21 a", "A20260064229", "43", 1⟩, ⟨"§ 23, stk. 6", "A20260064229", "140", 0⟩, ⟨"§ 23, stk. 6", "A20260064229", "141", 0⟩, ⟨"§ 23, stk. 6", "A20260064229", "142", 2⟩, ⟨"§ 23, stk. 6", "A20260064229", "142", 3⟩, ⟨"§ 24", "A20260064229", "147", 2⟩, ⟨"§ 24", "A20260064229", "148", 0⟩, ⟨"§ 24", "A20260064229", "150", 0⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 21, stk. 1", "A20260068029", "9", 0⟩, ⟨"§ 21, stk. 1", "A20260068029", "9 a", 0⟩, ⟨"§ 23, stk. 4", "A20260068029", "67", 1⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

end DkLaw.C.A20240100629
